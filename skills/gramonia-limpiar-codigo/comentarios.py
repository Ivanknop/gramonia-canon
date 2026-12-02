"""Lista los bloques de comentario de más de 200 caracteres.

Uso: python3 -I canon/skills/gramonia-limpiar-codigo/comentarios.py [carpetas...]
Por defecto revisa lib test tool. Sale con código 1 si encontró alguno.
"""

import os
import sys

LIMITE = 200
CARPETAS = ["lib", "test", "tool"]
MARCAS = {".dart": ("///", "//"), ".py": ("#",), ".sh": ("#",)}
SALTEAR = {".git", ".dart_tool", "build", "__pycache__", "canon"}


def comentario_al_final(linea, marca):
    """Texto de un comentario al final de una línea de código, o None."""
    comilla = None
    i = 0
    while i < len(linea):
        c = linea[i]
        if comilla:
            if c == "\\":
                i += 2
                continue
            if c == comilla:
                comilla = None
        elif c in "'\"":
            comilla = c
        elif linea.startswith(marca, i) and (marca != "#" or i == 0 or linea[i - 1].isspace()):
            return linea[i:].lstrip("/#").strip()
        i += 1
    return None


def bloques(lineas, marcas):
    """Devuelve (línea de inicio, largo) de cada bloque de comentario."""
    inicio, largo = None, 0
    for n, linea in enumerate(lineas, 1):
        texto = linea.strip()
        marca = next((m for m in marcas if texto.startswith(m)), None)
        if marca and not texto.startswith("#!"):
            contenido = texto[len(marca):].lstrip("/").strip()
            if inicio is None:
                inicio, largo = n, 0
            largo += len(contenido)
            continue
        if inicio is not None:
            yield inicio, largo
            inicio = None
        al_final = comentario_al_final(linea, marcas[-1]) if texto else None
        if al_final is not None:
            yield n, len(al_final)
    if inicio is not None:
        yield inicio, largo


def es_directiva(lineas, inicio):
    texto = lineas[inicio - 1].strip().lstrip("/").strip()
    return texto.startswith(("ignore:", "ignore_for_file:"))


def archivos(carpeta):
    if os.path.isfile(carpeta):
        yield carpeta
        return
    for raiz, dirs, nombres in os.walk(carpeta):
        dirs[:] = sorted(d for d in dirs if d not in SALTEAR)
        for nombre in sorted(nombres):
            yield os.path.join(raiz, nombre)


def main(args):
    encontrados = 0
    for carpeta in args or CARPETAS:
        if not os.path.exists(carpeta):
            continue
        for ruta in archivos(carpeta):
            marcas = MARCAS.get(os.path.splitext(ruta)[1])
            if not marcas:
                continue
            with open(ruta, encoding="utf-8", errors="replace") as f:
                lineas = f.read().splitlines()
            for inicio, largo in bloques(lineas, marcas):
                if largo > LIMITE and not es_directiva(lineas, inicio):
                    print(f"{ruta}:{inicio}: {largo} caracteres")
                    encontrados += 1
    if encontrados:
        print(f"{encontrados} comentario(s) de más de {LIMITE} caracteres.")
    return 1 if encontrados else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
