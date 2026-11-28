---
name: gramonia-sumar-al-canon
description: Sumar al canon de Gramonia (submódulo canon/) un personaje, lugar, bioma o hecho nuevo que invente un juego, y proponerlo en el repo gramonia-canon.
---

# Sumar algo al canon

Usala cuando el juego agrega algo que pasa a ser verdad del universo: un personaje, un lugar o bioma, algo que hizo Mututu, una palabra nueva.

1. Confirmá con Iván que es parte del universo y no solo de este juego. Si no lo confirmó, marcalo **(a confirmar)**.
2. Sumalo al archivo que corresponda dentro de `canon/universo/`, con el juego de donde sale entre paréntesis, por ejemplo `(Colores de Gramonia)`:
   - personaje → `personajes.md` (y su dibujo en `canon/assets/personajes/<id>.webp`, si hay)
   - lugar o bioma → `lugares.md`
   - algo de Mututu → `mututu.md`
   - hecho de la historia → `lineas-temporales.md`, en la línea del juego
   - palabra propia → `glosario.md`
3. Anotá en `canon/juegos.md`, en la sección del juego, qué aportó.
4. Si contradice algo del canon, no lo pises: preguntale a Iván. Los cuentos mandan.
5. Explicale a Iván en español simple qué cambió. Los cambios quedan dentro de `canon/`, en el repo del canon: nunca en un commit del juego. Commit, push o PR en `Ivanknop/gramonia-canon`, solo cuando Iván lo pida.
6. Cuando el canon esté publicado, en el juego: `git submodule update --remote canon` y un commit aparte con el submódulo actualizado.
