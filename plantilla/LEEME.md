# Plantilla para un juego nuevo de Gramonia

Copiá todo lo que hay en esta carpeta (incluidas `.devcontainer/` y `.gitignore`, que están ocultas) a la raíz del juego nuevo. Después, desde la raíz del juego:

```
git submodule add https://github.com/Ivanknop/gramonia-canon canon
bash canon/tool/enlazar-skills.sh
```

Completá el `CLAUDE.md` con lo propio del juego y borrá este `LEEME.md`.

- `.devcontainer/`: el mismo entorno que gramonia-steps (Flutter, Android SDK, JDK 17, Claude Code). Al crear el contenedor trae el canon y enlaza sus skills.
- `.gitignore`: el de gramonia-steps (no sube keystores, `docs/keys` ni `arte/`; `docs/` sí va a git).
- `CLAUDE.md`: arranca importando el canon con `@canon/CLAUDE.md`.
- Si el `Dockerfile` cambia en un juego (por ejemplo, otra versión de Android), conviene actualizarlo también acá.
