---
name: gramonia-arte
description: Pedir, nombrar y preparar dibujos y fondos de Gramonia (generados con Gemini) para que todos los juegos tengan el mismo estilo.
---

# Arte de Gramonia

Usala cuando haga falta un dibujo nuevo (personaje, lugar, objeto, fondo) o al sumar dibujos al juego.

1. Leé `canon/estilo/visual.md`. Si el dibujo es de un personaje o lugar del canon, leé cómo es en `canon/universo/`.
2. Si el personaje ya tiene dibujo en `canon/assets/personajes/`, usá ese. No generes otra versión distinta.
3. Para un dibujo nuevo, escribile a Iván el prompt para Gemini: describí al personaje o lugar como dice el canon y pedí el mismo estilo que los dibujos que ya hay. Personajes con fondo transparente; fondos verticales para celular.
4. Si Gemini devuelve el dibujo con el fondo de cuadritos grises y blancos pintado (falsa transparencia), limpialo con `python3 -I canon/tool/clean_checker.py entrada.jpeg salida.png` (necesita python3-pil, numpy y scipy) y revisalo a ojo antes de convertirlo.
5. Convertí los dibujos a WebP con `python3 -I canon/tool/convert_art.py [id ...]`, desde la raíz del juego. Carpetas: `arte/objetos/` → `assets/items/`, `arte/personajes/` → `assets/characters/`, `arte/lugares/*.gif` → `assets/places/`.
6. Nombre de archivo = `id`, en minúscula y con guion bajo (`hada_madrina.webp`). Formato WebP; animados, WebP animado.
7. Si el dibujo sirve para otros juegos (un personaje o lugar del canon), sumalo también a `canon/assets/` con la skill `gramonia-sumar-al-canon`.
