---
name: gramonia-arte
description: Pedir, nombrar y preparar dibujos y fondos de Gramonia (generados con Gemini) para que todos los juegos tengan el mismo estilo.
---

# Arte de Gramonia

Usala cuando haga falta un dibujo nuevo (personaje, lugar, objeto, fondo) o al sumar dibujos al juego.

1. Leé `canon/estilo/visual.md`. Si el dibujo es de un personaje o lugar del canon, leé cómo es en `canon/universo/`.
2. Si el personaje ya tiene dibujo en `canon/assets/personajes/`, usá ese. No generes otra versión distinta.
3. Para un dibujo nuevo, escribile a Iván el prompt para Gemini: describí al personaje o lugar como dice el canon y pedí el mismo estilo que los dibujos que ya hay. Personajes con fondo transparente; fondos verticales para celular.
4. Nombre de archivo = `id`, en minúscula y con guion bajo (`hada_madrina.webp`). Formato WebP; animados, WebP animado.
5. Si el dibujo sirve para otros juegos (un personaje o lugar del canon), sumalo también a `canon/assets/` con la skill `gramonia-sumar-al-canon`.
