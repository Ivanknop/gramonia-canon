---
name: gramonia-auditar-canon
description: Revisar un juego de Gramonia y separar lo que es solo suyo de lo que serviría a todos los juegos (código, dibujos, reglas, herramientas), sin mover nada hasta que Iván apruebe.
---

# Auditar qué va al canon

Usala cuando Iván pida revisar qué tiene un juego que serviría a los demás. Es una auditoría: entrega una lista y no mueve nada.

Lo que sea del universo (personajes, lugares, hechos) no va acá: es de la skill `gramonia-sumar-al-canon`.

1. Leé `canon/juegos.md` para saber qué juegos hay y qué dice "Próximo paso", y leé `canon/CLAUDE.md`.
2. Recorré el juego y anotá cada hallazgo en una de tres columnas: **solo de este juego**, **mejora para el canon** o **dudoso**. Mirá:
   - **Código**: widgets, tema, diálogos, variantes de género, música, guardado y migraciones genéricas. Lo que sirve a todos es candidato al paquete `gramonia_core`.
   - **Dibujos y tipografías**: personajes del universo que no están en `canon/assets/`, y archivos idénticos a los del canon que el juego tiene repetidos. Para encontrarlos, compará los hashes: `sha256sum` de los dos lados.
   - **Reglas del `CLAUDE.md` del juego**: las que ya dice el canon se borran del juego; las que valen para todos van a `canon/CLAUDE.md` o a `canon/juegos.md` (sección Stack).
   - **Herramientas**: lo de `tool/` que sirve a todos (como pasó con `clean_checker.py`) y lo del devcontainer que debería estar en `canon/plantilla/`.
   - **Lo aprendido a los golpes**, que conviene avisarles a los juegos nuevos (como lo de `--split-per-abi`).
3. Entregale a Iván una tabla: por cada fila, qué es, en qué columna va, qué se haría y cuánto trabajo es (poco, medio o mucho).
4. No muevas ni borres nada hasta que Iván apruebe. Lo que apruebe se hace así:
   - Los cambios del canon van en commits del repo del canon, nunca mezclados con los del juego.
   - Antes de mover o borrar algo del canon, revisá en cada juego de `canon/juegos.md` que no lo use.
   - No se toca la partida guardada: ni `GameSave`, ni sus migraciones, ni los `id` guardados, ni los tests de partidas viejas.
   - `flutter analyze` y `flutter test` sin errores antes y después.
   - Commits chicos y en español. Commit, push o PR, solo cuando Iván lo pida.
5. Explicale a Iván en español simple qué quedó hecho y qué quedó pendiente.
