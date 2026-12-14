@canon/CLAUDE.md

# NOMBRE DEL JUEGO

Qué es el juego en dos frases. En qué línea temporal de Gramonia pasa (ver `canon/universo/lineas-temporales.md`).

Es una app hecha por Iván: explicá los pasos en español simple.

## Stack y entorno

- Flutter (Dart) + Android SDK de línea de comandos + JDK 17, dentro del devcontainer de `.devcontainer/`. Sin Android Studio.
- Solo Android. Sin servidor: todo se guarda en el celular.
- El canon de Gramonia está en `canon/` (submódulo). Sus skills se enlazan en `.claude/skills/` con `bash canon/tool/enlazar-skills.sh` (el devcontainer lo hace solo).

## Reglas

- Todos los textos visibles en `lib/data/textos.dart`, salvo los de los créditos, que son iguales en todos los juegos y vienen en `gramonia_core`. Cifras e `id` en un archivo de datos en `lib/data/`.
- La lógica del juego en Dart puro, sin Flutter, con tests unitarios.
- Antes de terminar una tarea: `flutter analyze` y `flutter test` sin errores.
- Ninguna actualización puede perder el progreso guardado: `GameSave.version` y migración con test. En `GameSave.decode`, lo nuevo se lee con `>=`, nunca con `==`. Cada versión de `GameSave` deja una partida real en `test/fixtures/partidas/vN.json`, y un test revisa que todas se abran igual con las versiones más nuevas. Esos tests no se borran nunca.
- Reloj inyectable: la hora sale de un `Clock` (`SystemClock` en la app, uno fijo en los tests), nunca de `DateTime.now()` suelto en la lógica. Los días se guardan como texto `aaaa-mm-dd` (`dateKey`), en hora local. Así se pueden probar el cambio de día, las rachas y los bonos.
- Nunca subir al repo la keystore ni `key.properties`.
- **`docs/` es local:** a git van solo las notas de las releases (`docs/release-*.md`), el glosario del juego (`docs/glosario-*.md`) y `docs/codigo.md` (notas del código, con las versiones de la partida y cómo se convierte cada una); el resto (diseño, pendientes, pruebas, prompts) está en `.gitignore`. No sacarlo de ahí. Lo que hace falta para no romper partidas tiene que estar en git (CLAUDE.md, `docs/codigo.md` o el código). Nunca subir `docs/keys`.

## Reglas propias de este juego

(completar)

## Comandos útiles

- Conectar el celular por WiFi: `adb pair IP:PUERTO` y `adb connect IP:PUERTO`; verificar con `adb devices`.
- Correr en el celular: `flutter run`
- Traer lo nuevo del canon: `git submodule update --remote canon` y `bash canon/tool/enlazar-skills.sh`
- APK de release: `bash canon/tool/build_apk.sh release` (deja en `apk/` el de 64 bits, que se sube al release, y el de 32 bits; para probar, `debug`). El nombre sale del `name:` de `pubspec.yaml`; un segundo argumento lo cambia. **No uses `flutter build apk` a mano: siempre con `--split-per-abi`, desde la primera versión:** le suma 2000 al código de versión del APK de 64 bits. Si una versión sale con la opción y la siguiente sin ella, el código baja y Android no deja actualizar ("paquete no válido"). Pasó en gramonia-steps 1.2.1.
- Dibujos de `arte/` a WebP en `assets/`: `python3 -I canon/tool/convert_art.py [id ...]` (si Gemini pintó el fondo de cuadritos, antes `canon/tool/clean_checker.py`).
- Loops de música de `arte/musica/` a `assets/musica/`: `python3 -I canon/tool/make_loops.py [nombre ...]`. Los temas van en `tool/loops.json`.
