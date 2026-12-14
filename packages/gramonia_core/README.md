# gramonia_core

Paquete Dart con lo que comparten todos los juegos de Gramonia. Vive en el canon: cada juego lo tiene en `canon/packages/gramonia_core`.

## Qué tiene

| Qué | Para qué |
| --- | --- |
| `Clock`, `SystemClock`, `dateKey` | La hora sale de un reloj que se cambia en los tests. Los días, como texto `aaaa-mm-dd`, en hora local. |
| `Genero`, `segunGenero`, `conGenero`, `conNombre`, `paraQuienJuega`, `maxNombre`, `limpiarNombre` | Textos con el nombre de quien juega y las tres variantes de género (`{chico\|chica\|neutro}`). `Genero` se guarda en la partida: sus valores no cambian. |
| `gameTheme`, `titleFont`, `textFont`, `OutlinedText`, `registerFontLicenses` | El tema de Gramonia (Luckiest Guy y Nunito) y los títulos con contorno. `registerFontLicenses` recibe solo las tipografías que usa el juego. |
| `CreditsScreen` y sus textos (`creditosHistoria`, `creditosBlog`…) | La pantalla de créditos, igual en todos los juegos (skill `gramonia-creditos`). |
| `testPartidasGuardadas` (en `package:gramonia_core/testing.dart`) | Los tests de las partidas de cada versión (`test/fixtures/partidas/vN.json`). Solo para `test/`. |

Música, diálogos (`Linea`, `DialogueView`) y widgets (`Panel`, `GameImage`…) siguen en gramonia-steps. Llegan al paquete cuando el segundo juego los pida.

Sin dependencias externas (solo Flutter y `material_ui`): la función que abre el link de los créditos (`openLink`) la pone cada juego, con `url_launcher` o con un canal nativo propio.

## Cómo se suma a un juego

1. En el `pubspec.yaml` del juego:

   ```yaml
   dependencies:
     gramonia_core:
       path: canon/packages/gramonia_core
   ```

2. Las tipografías las declara el juego, en su `pubspec.yaml` (desde `canon/assets/fuentes/` o su copia). El paquete solo usa los nombres de familia `LuckiestGuy` y `Nunito`:

   ```yaml
   flutter:
     assets:
       - canon/assets/fuentes/Nunito/OFL.txt
       - canon/assets/fuentes/LuckiestGuy/LICENSE.txt
     fonts:
       - family: LuckiestGuy
         fonts:
           - asset: canon/assets/fuentes/LuckiestGuy/LuckiestGuy-Regular.ttf
       - family: Nunito
         fonts:
           - asset: canon/assets/fuentes/Nunito/static/Nunito-Regular.ttf
           - asset: canon/assets/fuentes/Nunito/static/Nunito-Italic.ttf
             style: italic
           - asset: canon/assets/fuentes/Nunito/static/Nunito-Bold.ttf
             weight: 700
           - asset: canon/assets/fuentes/Nunito/static/Nunito-ExtraBold.ttf
             weight: 800
   ```

3. En el código: `import 'package:gramonia_core/gramonia_core.dart';`. En la lógica en Dart puro (sin Flutter), `import 'package:gramonia_core/logica.dart';`: trae solo el reloj, el género y el nombre. Al arrancar, `registerFontLicenses(nunitoLicense: ..., luckiestGuyLicense: ...)` con las rutas de los `.txt` de arriba.

4. En los tests de la partida:

   ```dart
   import 'package:gramonia_core/testing.dart';

   void main() {
     testPartidasGuardadas<GameSave>(
       desde: 8, // la primera versión con partida guardada
       versionActual: GameSave.version,
       leer: GameSave.decode,
       guardar: (partida) => partida.encode(),
     );
   }
   ```

   `leer` tiene que aguantar que falte un campo (con un valor por defecto): para probar las versiones más nuevas, el test solo cambia el número de versión.

Después de traer un canon nuevo: `flutter pub get`, `flutter analyze` y `flutter test` en el juego.

## Para cambiar el paquete

Se cambia en el canon, con la skill `gramonia-actualizar`. Dentro de `packages/gramonia_core`: `flutter pub get`, `flutter analyze` y `flutter test` sin errores. Lo que cambie acá cambia en todos los juegos: no se renombra ni se borra nada sin revisar que ningún juego lo use.
