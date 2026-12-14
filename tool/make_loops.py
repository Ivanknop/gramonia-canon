"""Recorta un loop de cada tema de arte/musica/ y lo pasa a OGG.

Desde la raíz del juego (opcional: solo algunos nombres):

    python3 -I canon/tool/make_loops.py [nombre ...]

Los temas de cada juego van en tool/loops.json (ver LOOPS_HELP).

Para cada tema:
1. Calcula el tempo (pulsos por minuto) y dónde caen los compases (4 pulsos).
2. Prueba cortes que empiezan y terminan al comienzo de un compás y duran
   entre MIN_LEN y MAX_LEN segundos. Elige el que mejor empalma: lo que suena
   justo después del final se tiene que parecer a lo que suena al principio.
3. Une el final con el principio con un fundido cruzado corto (XFADE).
4. Exporta a assets/musica/<nombre>.ogg (Vorbis, 96 kbps).

Con "entero": true, el tema se pasa entero a OGG, sin buscar el loop.

Necesita: python3-numpy, python3-scipy y ffmpeg.
"""

import json
import subprocess
import sys
from pathlib import Path

import numpy as np

ROOT = Path.cwd()
SRC = ROOT / 'arte/musica'
DST = ROOT / 'assets/musica'
LOOPS = ROOT / 'tool/loops.json'

RATE = 44100
MIN_LEN = 40.0  # Segundos.
MAX_LEN = 60.0
XFADE = 0.2  # Segundos de fundido cruzado en la unión.
BITRATE = '96k'

LOOPS_HELP = """tool/loops.json se arma así:

{
  "intro": {"archivo": "Walking_for_Gramonia.mp3", "desde": 11.0},
  "tienda/mar_en_calma": {"archivo": "mar_en_calma.mp3", "desde": 0.0, "max": 45.0},
  "fondo": {"archivo": "Path_Through_the_Ferns.mp3", "entero": true}
}

- La clave es el nombre en assets/musica/ (sin .ogg; puede llevar carpeta).
- "archivo": el tema, en arte/musica/.
- "desde": segundo desde el que puede empezar el loop (0.0 = el comienzo).
- "max" (opcional): duración máxima del loop, en segundos (si no, 60).
- "entero" (opcional): true para pasar el tema entero, sin recortar un loop."""


def read_tracks() -> dict[str, tuple[str, float, float | None]]:
    """Los temas de tool/loops.json: nombre -> (archivo, desde, máximo).

    El máximo es None si el tema va entero."""
    if not LOOPS.is_file():
        sys.exit(f'Falta tool/loops.json en el juego.\n\n{LOOPS_HELP}')
    try:
        data = json.loads(LOOPS.read_text())
        return {
            name: (t['archivo'], float(t.get('desde', 0.0)),
                   None if t.get('entero') is True
                   else float(t.get('max', MAX_LEN)))
            for name, t in data.items()
        }
    except KeyError as e:
        sys.exit(f'En tool/loops.json falta el campo {e}.\n\n{LOOPS_HELP}')
    except (ValueError, TypeError, AttributeError) as e:
        sys.exit(f'tool/loops.json está mal armado ({e}).\n\n{LOOPS_HELP}')


# Análisis.
HOP = 512
WIN = 2048


def decode(path: Path) -> np.ndarray:
    """Audio estéreo en float32, forma (muestras, 2)."""
    raw = subprocess.run(
        ['ffmpeg', '-v', 'error', '-i', str(path), '-f', 'f32le',
         '-ac', '2', '-ar', str(RATE), '-'],
        check=True, capture_output=True,
    ).stdout
    return np.frombuffer(raw, dtype=np.float32).reshape(-1, 2).copy()


def spectrogram(mono: np.ndarray) -> np.ndarray:
    """Magnitudes en escala logarítmica, una fila por cuadro de HOP."""
    window = np.hanning(WIN).astype(np.float32)
    frames = 1 + (len(mono) - WIN) // HOP
    idx = np.arange(WIN)[None, :] + HOP * np.arange(frames)[:, None]
    spec = np.abs(np.fft.rfft(mono[idx] * window, axis=1))
    # Juntar las frecuencias en 48 bandas logarítmicas (más robusto).
    freqs = np.fft.rfftfreq(WIN, 1 / RATE)
    edges = np.geomspace(40, 12000, 49)
    bands = np.stack(
        [spec[:, (freqs >= lo) & (freqs < hi)].sum(axis=1)
         for lo, hi in zip(edges[:-1], edges[1:])],
        axis=1,
    )
    return np.log1p(bands)


def onsets(spec: np.ndarray) -> np.ndarray:
    flux = np.maximum(0, np.diff(spec, axis=0)).sum(axis=1)
    flux = np.concatenate([[0], flux])
    return flux - flux.mean()


def tempo_and_beats(env: np.ndarray) -> tuple[float, np.ndarray]:
    """Período del pulso (en cuadros) y cuadros donde caen los pulsos."""
    fps = RATE / HOP
    ac = np.correlate(env, env, mode='full')[len(env) - 1:]
    lags = np.arange(len(ac))
    bpm = 60 * fps / np.maximum(lags, 1)
    ok = (bpm >= 60) & (bpm <= 180)
    # Leve preferencia por tempos cerca de 110 (evita duplicar o partir).
    weight = np.exp(-0.5 * (np.log2(bpm / 110) / 1.0) ** 2)
    period = lags[ok][np.argmax((ac * weight)[ok])]
    # Afinar el período con precisión de fracción de cuadro.
    best, best_score = float(period), -np.inf
    for p in np.linspace(period - 1, period + 1, 81):
        for phase in np.linspace(0, p, 40, endpoint=False):
            pos = np.arange(phase, len(env) - 1, p).astype(int)
            score = env[pos].sum()
            if score > best_score:
                best, best_score, best_phase = p, score, phase
    beats = np.arange(best_phase, len(env) - 1, best)
    return best, beats


def downbeats(env: np.ndarray, beats: np.ndarray) -> np.ndarray:
    """De cada 4 pulsos, el que más se marca es el comienzo del compás."""
    idx = beats.astype(int)
    scores = [env[idx[k::4]].mean() for k in range(4)]
    return beats[int(np.argmax(scores))::4]


def similarity(spec: np.ndarray, a: int, b: int, length: int) -> float:
    """Cuánto se parecen dos tramos del espectrograma (1 = iguales)."""
    x, y = spec[a:a + length].ravel(), spec[b:b + length].ravel()
    if len(x) != len(y) or len(x) == 0:
        return -1.0
    return float(np.dot(x, y) / (np.linalg.norm(x) * np.linalg.norm(y)))


def best_loop(audio: np.ndarray, min_start: float,
              max_len: float = MAX_LEN) -> dict:
    mono = audio.mean(axis=1)
    spec = spectrogram(mono)
    env = onsets(spec)
    period, beats = tempo_and_beats(env)
    bars = downbeats(env, beats)
    fps = RATE / HOP
    compare = int(2.0 * fps)  # Se comparan 2 segundos.

    starts = [b for b in bars if min_start - 0.05 <= b / fps <= min_start + 12]
    if min_start > 0:
        # Si se pidió un segundo exacto, el compás más cercano a ese segundo.
        starts = starts[:1]
    best = None
    for s in starts:
        for e in bars:
            length = (e - s) / fps
            if not MIN_LEN <= length <= max_len:
                continue
            if int(e) + compare >= len(spec):
                continue
            score = similarity(spec, int(s), int(e), compare)
            # Lo de justo antes del final y del principio, también.
            score += 0.5 * similarity(
                spec, int(s) - compare // 2, int(e) - compare // 2,
                compare // 2,
            ) if s > compare else 0
            if best is None or score > best['score']:
                best = {'start': s / fps, 'end': e / fps, 'score': score}
    if best is None:
        raise SystemExit('No encontré un loop de la duración pedida.')
    best['bpm'] = 60 * fps / period
    return best


def render(audio: np.ndarray, start: float, end: float) -> np.ndarray:
    """El loop: de start a end, y lo que sigue a end fundido en el inicio."""
    s, e, n = int(start * RATE), int(end * RATE), int(XFADE * RATE)
    loop = audio[s:e].copy()
    t = np.linspace(0, np.pi / 2, n, dtype=np.float32)[:, None]
    tail = audio[e:e + n]
    loop[:n] = loop[:n] * np.sin(t) + tail * np.cos(t)
    return loop


def encode(loop: np.ndarray, dst: Path) -> None:
    subprocess.run(
        ['ffmpeg', '-v', 'error', '-y', '-f', 'f32le', '-ar', str(RATE),
         '-ac', '2', '-i', '-', '-c:a', 'libvorbis', '-b:a', BITRATE,
         str(dst)],
        input=loop.astype(np.float32).tobytes(), check=True,
    )


def main() -> None:
    if not (ROOT / 'pubspec.yaml').is_file():
        sys.exit('No hay pubspec.yaml acá. Correlo desde la raíz del juego.')
    tracks = read_tracks()
    only = set(sys.argv[1:])  # Opcional: solo estos nombres.
    if unknown := only - tracks.keys():
        sys.exit(f'No están en tool/loops.json: {", ".join(sorted(unknown))}')
    DST.mkdir(parents=True, exist_ok=True)
    for name, (file, min_start, max_len) in tracks.items():
        if only and name not in only:
            continue
        if not (SRC / file).is_file():
            sys.exit(f'No encuentro arte/musica/{file} (tema "{name}").')
        audio = decode(SRC / file)
        dst = DST / f'{name}.ogg'
        dst.parent.mkdir(parents=True, exist_ok=True)
        if max_len is None:
            encode(audio[int(min_start * RATE):], dst)
            print(f'{dst.relative_to(ROOT)}: {file}, entero, '
                  f'{dst.stat().st_size // 1024} KB')
            continue
        loop = best_loop(audio, min_start, max_len)
        encode(render(audio, loop['start'], loop['end']), dst)
        print(
            f'{dst.relative_to(ROOT)}: {file}, {loop["bpm"]:.0f} pulsos/min, '
            f'de {loop["start"]:.2f} s a {loop["end"]:.2f} s '
            f'({loop["end"] - loop["start"]:.1f} s), '
            f'parecido {loop["score"]:.3f}, {dst.stat().st_size // 1024} KB'
        )


if __name__ == '__main__':
    main()
