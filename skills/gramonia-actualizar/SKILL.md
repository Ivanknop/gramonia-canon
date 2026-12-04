---
name: gramonia-actualizar
description: Actualizar en orden el canon, un juego después de publicar el canon, o sacar una versión nueva de un juego sin perder la partida guardada.
---

# Actualizar

Usala para cambiar el canon, para traer el canon nuevo a un juego o para sacar una versión nueva de un juego.

Reglas para todo: ninguna actualización puede perder la partida guardada; `flutter analyze` y `flutter test` sin errores antes y después; commits chicos y en español. Commit, push o PR, solo cuando Iván lo pida.

## El canon

1. Los cambios del canon se hacen en el repo gramonia-canon (o dentro de `canon/` de un juego, que es el mismo repo), en una rama propia y con commits aparte de los del juego.
2. Antes de borrar o renombrar algo del canon, revisá en cada juego de `canon/juegos.md` que no lo use.
3. Push y PR solo cuando Iván lo pida. Iván mergea.

## Cada juego, después de publicar el canon

1. `git submodule update --remote canon`
2. `bash canon/tool/enlazar-skills.sh`: así aparecen las skills nuevas y se borran las que ya no están.
3. Si el canon cambió reglas, revisá el `CLAUDE.md` del juego para no repetir lo que ya dice el canon. Si cambiaron dibujos que usa el juego, corré sus chequeos de dibujos, si tiene (por ejemplo `dart run tool/check_art.dart`).
4. `flutter analyze` y `flutter test`.
5. Un commit solo con el submódulo: "Canon actualizado a <sha corto>" (el sha sale de `git -C canon rev-parse --short HEAD`).

## Sacar una versión nueva de un juego

1. Si cambió lo que se guarda: subí `GameSave.version`, migrá en `GameSave.decode` y sumá un test que cargue una partida real de la versión anterior. En `GameSave.decode`, lo que existe desde una versión se lee con `>=` (por ejemplo `if (version >= 9)`), nunca con `==`. Guardá una partida real con la app nueva en `test/fixtures/partidas/vN.json`: un test exige una por cada versión y revisa que cada una se abra igual con cualquier versión más nueva. Los tests de partidas viejas no se borran nunca.
2. Subí `version` en `pubspec.yaml` (nombre y código). Si el juego tiene un archivo de versión en `lib/data/`, subilo también.
3. `flutter analyze` y `flutter test`. Después probá en el celular instalando encima de la versión anterior, sin desinstalar: la partida tiene que seguir.
4. `bash canon/tool/build_apk.sh release` (no `flutter build apk` a mano). Al release de GitHub se sube el APK de 64 bits que queda en `apk/` (`app-<juego>-<versión>-release.apk`). **Siempre con `--split-per-abi`, desde la primera versión:** le suma 2000 al código de versión del APK de 64 bits. Si una versión sale con la opción y la siguiente sin ella, el código baja y Android no deja actualizar ("paquete no válido"). Pasó en gramonia-steps 1.2.1.
5. Notas de la versión en `docs/` y un tag. Push solo cuando Iván lo pida.
