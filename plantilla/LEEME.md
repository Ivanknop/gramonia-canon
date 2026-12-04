# Plantilla para un juego nuevo de Gramonia

Lo normal es crear el juego con `nuevo-proyecto.sh` o `nuevo-proyecto.ps1`, en la raíz del canon (ver el README del canon, sección "Juego nuevo"). Esta carpeta es lo que esos scripts copian.

## A mano (alternativa)

Copiá todo lo que hay en esta carpeta (incluidos `.devcontainer/`, `.gitignore` y `.gitattributes`, que están ocultos) a la raíz del juego nuevo. Después, desde la raíz del juego:

```
git submodule add https://github.com/Ivanknop/gramonia-canon canon
bash canon/tool/enlazar-skills.sh
```

Completá el `CLAUDE.md` con lo propio del juego y borrá este `LEEME.md`.

- `.devcontainer/`: el mismo entorno que gramonia-steps (Flutter, Android SDK, JDK 17, Claude Code). Al crear el contenedor trae el canon y enlaza sus skills.
- **Volumen de `.android`:** el volumen de `.android` guarda la clave de debug con la que está firmada la app instalada en el celular. En un juego que ya existe, no le cambies el nombre (ni pases al devcontainer nuevo de la plantilla sin pensarlo): con un volumen nuevo se pierde la clave y el celular no acepta la actualización. gramonia-steps sigue con su devcontainer viejo (volumen `gramonia-android`) por eso. Si el volumen está vacío, `post-create.sh` restaura la clave desde `.devcontainer/android-keys/debug.keystore`, si existe esa copia (no va a git).
- `.gitignore`: el de gramonia-steps (no sube keystores ni `arte/`). `docs/` es local: a git van solo `docs/release-*.md`, `docs/glosario-*.md` y `docs/codigo.md`. `docs/keys` nunca se sube.
- `CLAUDE.md`: arranca importando el canon con `@canon/CLAUDE.md`.
- Si el `Dockerfile` cambia en un juego (por ejemplo, otra versión de Android), conviene actualizarlo también acá.
