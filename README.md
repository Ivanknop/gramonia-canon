# Gramonia: canon del universo

Base común de todos los juegos de Gramonia, el universo de los [Cuentos de Gramonia](https://cuentosdegramonia.substack.com/), de Iván y Regina Knopoff.

Acá vive lo que es verdad en Gramonia: el mundo, los personajes, los lugares, Mututu, el estilo de los textos y de los dibujos. Cada juego lo incluye y, cuando agrega algo al universo, lo suma acá.

## Qué hay

| Carpeta | Qué tiene |
| --- | --- |
| `CLAUDE.md` | Contexto base para Claude Code. Cada juego lo importa. |
| `universo/mundo.md` | La isla, el Árbol Mágico y las reglas del mundo. |
| `universo/personajes.md` | Quién es quién. |
| `universo/lugares.md` | Lugares y biomas de la isla. |
| `universo/mututu.md` | Mututu y la Isla Negra. |
| `universo/lineas-temporales.md` | Qué pasa en cada juego y en qué línea temporal. |
| `universo/glosario.md` | Palabras propias de Gramonia. |
| `universo/cuentos.md` | Los cuentos publicados: la fuente principal. |
| `cuentos/` | El texto completo de cada cuento, en Markdown. |
| `estilo/escritura.md` | Cómo se escriben los textos. |
| `estilo/visual.md` | Tipografías, colores e ilustraciones. |
| `juegos.md` | Los juegos y qué aportó cada uno. |
| `assets/` | Personajes y tipografías para usar en los juegos. |
| `skills/` | Skills de Claude Code para todos los juegos: textos, sumar al canon, arte, créditos, limpiar código, auditar qué va al canon y actualizar. |
| `packages/gramonia_core/` | Paquete Dart con lo que comparten los juegos: reloj, género y nombre, tema, créditos y la ayuda para los tests de partidas. Ver su README. |
| `plantilla/` | Lo que se copia a un juego nuevo: devcontainer, `.gitignore` y `CLAUDE.md`. |
| `tool/enlazar-skills.sh` | Enlaza las skills en `.claude/skills/` del juego. |
| `tool/clean_checker.py` | Saca el fondo de cuadritos pintado (falsa transparencia) de los dibujos de Gemini. |
| `tool/convert_art.py` | Pasa los dibujos de `arte/` a WebP en `assets/`: objetos y personajes sin fondo blanco; fondos (solo los que se nombran) y lugares enteros. Desde la raíz del juego: `python3 -I canon/tool/convert_art.py [id ...]`. |
| `tool/make_loops.py` | Recorta un loop de cada tema de `arte/musica/` y lo pasa a OGG en `assets/musica/` (o el tema entero, con `"entero": true`). Los temas van en `tool/loops.json` del juego. Desde la raíz del juego: `python3 -I canon/tool/make_loops.py [nombre ...]`. |
| `tool/build_apk.sh` | Arma el APK en `apk/`, siempre con `--split-per-abi` y el nombre del juego. Desde la raíz del juego: `bash canon/tool/build_apk.sh debug\|release [nombre]`. |
| `nuevo-proyecto.sh` / `nuevo-proyecto.ps1` | Crean un juego nuevo a partir de `plantilla/`. |
| `LICENSE` | Derechos de autor del canon. Las tipografías tienen su propia licencia. |

## Cómo lo usa un juego

**Juego nuevo:** un solo comando, desde la raíz del canon (o con su ruta completa).

En Linux (o Git Bash en Windows):

```
bash nuevo-proyecto.sh colores-de-gramonia ~/Informatica/apps linux ar.knopoff
```

En Windows (PowerShell 5.1 o 7):

```
.\nuevo-proyecto.ps1 -Nombre colores-de-gramonia -Ruta C:\Informatica\apps -Os windows -Org ar.knopoff
```

El `org` es opcional: si no lo pasás, se pregunta en la terminal. Cuidado: el `applicationId` de Android que se arma con `org` + nombre no se puede cambiar después de publicar la app.

El script crea `<ruta>/<nombre>`, copia `plantilla/`, agrega este repo como submódulo en `canon/`, inicializa git y arma un commit inicial (si tu git tiene `user.name`/`user.email` configurados). El parámetro `os` es la compu donde vas a programar, no el contenedor (que siempre es Linux): en Windows evita symlinks en el host, normaliza finales de línea a LF y agrega `.vscode/settings.json`; en Linux enlaza las skills de una vez y marca `post-create.sh` como ejecutable. El devcontainer, al crearse, corre `flutter create` para armar el proyecto Flutter.

Al terminar, el script imprime los próximos pasos según tu sistema (Docker, VS Code con Dev Containers, etc.).

**Juego que ya existe** (como gramonia-steps):

1. Agregar este repo como submódulo, en la carpeta `canon/` del juego:

   ```
   git submodule add https://github.com/Ivanknop/gramonia-canon canon
   ```

2. En el `CLAUDE.md` del juego, poner esta línea arriba de todo:

   ```
   @canon/CLAUDE.md
   ```

3. Enlazar las skills: `bash canon/tool/enlazar-skills.sh`. Sumá esa línea al `post-create.sh` del devcontainer, después de `git submodule update --init`.

4. Para traer cambios nuevos del canon: `git submodule update --remote canon` y después `bash canon/tool/enlazar-skills.sh` (suma las skills nuevas y borra las que ya no están). Los pasos completos están en la skill `gramonia-actualizar`.

Quien clona un juego por primera vez usa `git clone --recursive`, o después corre `git submodule update --init`.

## Cómo crece

- Lo que un juego invente y quede como verdad del universo (un personaje, un lugar, algo que hizo Mututu) se suma acá, en el archivo que corresponda, y se anota en `juegos.md`.
- Los cuentos mandan. Si un juego contradice un cuento, se corrige el juego o se aclara que pasa en otra línea temporal (`universo/lineas-temporales.md`).
- Lo que todavía no está decidido se marca con **(a confirmar)**.
