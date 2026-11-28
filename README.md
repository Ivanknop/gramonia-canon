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
| `estilo/escritura.md` | Cómo se escriben los textos. |
| `estilo/visual.md` | Tipografías, colores e ilustraciones. |
| `juegos.md` | Los juegos y qué aportó cada uno. |
| `assets/` | Personajes y tipografías para usar en los juegos. |
| `skills/` | Skills de Claude Code para todos los juegos: textos, sumar al canon, arte. |
| `plantilla/` | Lo que se copia a un juego nuevo: devcontainer, `.gitignore` y `CLAUDE.md`. |
| `tool/enlazar-skills.sh` | Enlaza las skills en `.claude/skills/` del juego. |
| `tool/clean_checker.py` | Saca el fondo de cuadritos pintado (falsa transparencia) de los dibujos de Gemini. |

## Cómo lo usa un juego

**Juego nuevo:** copiá el contenido de `plantilla/` a la raíz del juego y seguí `plantilla/LEEME.md`. Ya trae el devcontainer, el `.gitignore` y un `CLAUDE.md` que importa el canon.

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

4. Para traer cambios nuevos del canon: `git submodule update --remote canon`.

Quien clona un juego por primera vez usa `git clone --recursive`, o después corre `git submodule update --init`.

## Cómo crece

- Lo que un juego invente y quede como verdad del universo (un personaje, un lugar, algo que hizo Mututu) se suma acá, en el archivo que corresponda, y se anota en `juegos.md`.
- Los cuentos mandan. Si un juego contradice un cuento, se corrige el juego o se aclara que pasa en otra línea temporal (`universo/lineas-temporales.md`).
- Lo que todavía no está decidido se marca con **(a confirmar)**.
