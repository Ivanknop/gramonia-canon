---
name: gramonia-arte
description: Pedir, nombrar y preparar dibujos y fondos de Gramonia (generados con Gemini) para que todos los juegos tengan el mismo estilo.
---

# Arte de Gramonia

Usala cuando haga falta un dibujo nuevo (personaje, lugar, objeto, fondo) o al sumar dibujos al juego.

1. Leé `canon/estilo/visual.md`. Si el dibujo es de un personaje o lugar del canon, leé cómo es en `canon/universo/`.
2. Si el personaje ya tiene dibujo en `canon/assets/personajes/`, usá ese. No generes otra versión distinta.
3. Para un dibujo nuevo, escribile a Iván el prompt para Gemini: describí al personaje o lugar como dice el canon y usá el prompt base de `canon/estilo/visual.md`, con un dibujo de referencia adjunto. Personajes y objetos con fondo blanco liso (después se saca); fondos verticales para celular.
4. Si Gemini devuelve el dibujo con el fondo de cuadritos grises y blancos pintado (falsa transparencia), limpialo con `python3 -I canon/tool/clean_checker.py entrada.jpeg salida.png` (necesita python3-pil, numpy y scipy) y revisalo a ojo antes de convertirlo.
5. Antes de convertir, revisá los archivos que bajaste de Gemini: a veces llegan con la extensión repetida (`barco.jpeg.jpeg`) o fuera de su carpeta, y así `convert_art.py` no los encuentra.
6. Convertí los dibujos a WebP con `python3 -I canon/tool/convert_art.py [id ...]`, desde la raíz del juego. Carpetas: `arte/objetos/` → `assets/objetos/`, `arte/personajes/` → `assets/personajes/`, `arte/fondos/` → `assets/fondos/`, `arte/lugares/*.gif` → `assets/lugares/`.
7. El dibujo quieto de un personaje animado se saca del primer cuadro de la animación ya convertida (el `.webp`), no del GIF crudo: los puntitos del fondo del GIF achican el recorte. Así se hizo `sofia_frente.webp` en gramonia-steps.
8. Si el juego cambia el color de una parte del dibujo (como las caperuzas de Sofía), lo que tiene un color parecido y no es esa parte (una bandera, el cielo) necesita una máscara antes. Si no, también cambia de color.
9. Nombre de archivo = `id`, en minúscula y con guion bajo (`hada_madrina.webp`). Formato WebP; animados, WebP animado.
10. Si el dibujo sirve para otros juegos (un personaje o lugar del canon), sumalo también a `canon/assets/` con la skill `gramonia-sumar-al-canon`.
