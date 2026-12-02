# Gramonia: contexto común de todos los juegos

Este juego pasa en Gramonia, el universo de los Cuentos de Gramonia (https://cuentosdegramonia.substack.com/), de Iván y su hija Regi (Regina Knopoff). Son cuentos de padre e hija para antes de dormir. Los juegos son gratis y sin fines comerciales, para chicas y chicos de primaria.

Este archivo viene del repo `gramonia-canon`, incluido en el juego como submódulo en `canon/`. Lo que diga el canon sobre el universo manda sobre lo que diga cada juego.

## Antes de escribir textos o inventar algo del universo

- Leé `canon/universo/mundo.md` y el archivo que corresponda: `personajes.md`, `lugares.md`, `mututu.md`, `glosario.md`.
- Revisá `canon/universo/lineas-temporales.md` para saber en qué línea temporal pasa este juego.
- Escribí como dice `canon/estilo/escritura.md`. Dibujos y pantallas, como dice `canon/estilo/visual.md`.
- No contradigas el canon. Si el juego necesita algo que el canon no dice, inventalo con el tono de los cuentos y proponé sumarlo al canon (ver abajo).

## Resumen del universo

- Gramonia es una isla enorme llena de magia. En el centro está el **Árbol Mágico**: su copa es el cielo y sus raíces son el suelo de la isla. Si el Árbol sufre, la isla sufre. **Todos los caminos conducen al Árbol Mágico.**
- Las estrellas no son estrellas: son plumas del **Rocanón**, el ave enorme que anida en la copa del Árbol.
- Hay Caperucitas (con caperuzas de colores) y Lobos. Cada lugar tiene un único Lobo guardián.
- **Mututu** dormía hace miles de años en la Isla Negra, lejos, más allá de las Islas Arcoíris. Es la amenaza de los juegos.
- Protagonista del primer juego: **Sofía**, una Caperucita aprendiz.
- No hay combate ni violencia. Los problemas se resuelven ayudando, juntando, armando, hablando.

## Skills

El canon trae skills, enlazadas en `.claude/skills/`. Usalas:

- `gramonia-textos`: escribir o revisar textos que ve quien juega.
- `gramonia-sumar-al-canon`: agregar al universo un personaje, lugar o hecho.
- `gramonia-arte`: pedir y preparar dibujos.
- `gramonia-creditos`: armar o revisar la pantalla de créditos.
- `gramonia-limpiar-codigo`: limpiar comentarios, archivos de testeo que sobran y tests repetidos.
- `gramonia-auditar-canon`: ver qué tiene un juego que serviría a todos.
- `gramonia-actualizar`: actualizar el canon, traerlo a un juego y sacar versiones.

Después de actualizar el canon en un juego, corré `bash canon/tool/enlazar-skills.sh` (ver la skill `gramonia-actualizar`).

## Reglas fijas de texto

- Español rioplatense, con voseo. A quien juega se le habla de "vos".
- Frases cortas, para primaria. Humor suave y ternura.
- Quien juega elige chico, chica o "prefiero no decir". Todo texto con género lleva tres variantes: `{chico|chica|neutro}`, por ejemplo `{Bienvenido|Bienvenida|Qué alegría tenerte}`. La neutra no usa "o/a" ni "x".
- Los nombres de lugares y personajes se escriben como en `canon/universo/glosario.md`.

## Cuando el juego agrega algo al universo

1. Sumalo al archivo del canon que corresponda, marcado con el juego de donde sale, por ejemplo `(Colores de Gramonia)`.
2. Anotalo en `canon/juegos.md`.
3. Los cambios del canon van en commits del repo del canon (dentro de `canon/`), nunca mezclados con los commits del juego. Commit, push o PR, solo cuando Iván lo pida. Después de publicar el canon, se actualiza el submódulo en el juego, con su propio commit.
4. Varios juegos usan el canon: no borres ni renombres archivos sin revisar que ningún juego los use.
5. Lo que no esté decidido por Iván va marcado **(a confirmar)**.

## Stack común

Los juegos se hacen en Flutter (Dart), para Android, sin servidor. Seguí las convenciones de `canon/juegos.md` (sección Stack).
