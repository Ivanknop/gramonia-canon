@canon/CLAUDE.md

# NOMBRE DEL JUEGO

Qué es el juego en dos frases. En qué línea temporal de Gramonia pasa (ver `canon/universo/lineas-temporales.md`).

Es una app hecha por Iván: explicá los pasos en español simple.

## Stack y entorno

- Flutter (Dart) + Android SDK de línea de comandos + JDK 17, dentro del devcontainer de `.devcontainer/`. Sin Android Studio.
- Solo Android. Sin servidor: todo se guarda en el celular.
- El canon de Gramonia está en `canon/` (submódulo). Sus skills se enlazan en `.claude/skills/` con `bash canon/tool/enlazar-skills.sh` (el devcontainer lo hace solo).

## Reglas

- Todos los textos visibles en `lib/data/textos.dart`. Cifras e `id` en un archivo de datos en `lib/data/`.
- La lógica del juego en Dart puro, sin Flutter, con tests unitarios.
- Antes de terminar una tarea: `flutter analyze` y `flutter test` sin errores.
- Ninguna actualización puede perder el progreso guardado: `GameSave.version` y migración con test. En `GameSave.decode`, lo nuevo se lee con `>=`, nunca con `==`. Cada versión de `GameSave` deja una partida real en `test/fixtures/partidas/vN.json`, y un test revisa que todas se abran igual con las versiones más nuevas. Esos tests no se borran nunca.
- Reloj inyectable: la hora sale de un `Clock` (`SystemClock` en la app, uno fijo en los tests), nunca de `DateTime.now()` suelto en la lógica. Los días se guardan como texto `aaaa-mm-dd` (`dateKey`), en hora local. Así se pueden probar el cambio de día, las rachas y los bonos.
- Nunca subir al repo la keystore ni `key.properties`.

## Reglas propias de este juego

(completar)

## Comandos útiles

- Conectar el celular por WiFi: `adb pair IP:PUERTO` y `adb connect IP:PUERTO`; verificar con `adb devices`.
- Correr en el celular: `flutter run`
- Traer lo nuevo del canon: `git submodule update --remote canon` y `bash canon/tool/enlazar-skills.sh`
- APK de release: `flutter build apk --release --split-per-abi` (al release se sube `app-arm64-v8a-release.apk`). **Siempre con `--split-per-abi`, desde la primera versión:** le suma 2000 al código de versión del APK de 64 bits. Si una versión sale con la opción y la siguiente sin ella, el código baja y Android no deja actualizar ("paquete no válido"). Pasó en gramonia-steps 1.2.1.
