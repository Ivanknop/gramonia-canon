---
name: gramonia-textos
description: Escribir o revisar textos visibles de un juego de Gramonia (diálogos, avisos, botones, historia) para que sigan el canon, el tono de los cuentos y las tres variantes de género.
---

# Textos de Gramonia

Usala cada vez que escribas o cambies un texto que ve quien juega.

1. Leé `canon/estilo/escritura.md` y `canon/universo/glosario.md`. Si el texto nombra personajes o lugares, leé también `canon/universo/personajes.md` y `canon/universo/lugares.md`.
2. Escribí el texto en `lib/data/textos.dart`, nunca suelto en un widget. Los textos de los créditos no: son iguales en todos los juegos y están en `canon/packages/gramonia_core/lib/src/textos_creditos.dart`.
3. Revisá cada texto con esta lista:
   - Frases cortas, para primaria. Voseo.
   - Nombres escritos como en el glosario (Árbol Mágico, Rocanón, Mututu sin artículo).
   - Si tiene género de quien juega: tres variantes `{chico|chica|neutro}`, y la neutra reformula (sin "o/a", "x" ni "e").
   - Cada personaje habla como dice el canon (los Lobos, poco; las hormigas no hablan, bailan).
   - No contradice el canon ni la línea temporal del juego (`canon/universo/lineas-temporales.md`).
   - Nada de violencia: Mututu se calma, no se derrota.
4. Si el texto inventa algo del universo que no está en el canon, avisale a Iván y usá la skill `gramonia-sumar-al-canon`.
