---
name: gramonia-creditos
description: Armar o revisar la pantalla de créditos de un juego de Gramonia, para que sea igual en todos los juegos.
---

# Pantalla de créditos

Usala cuando un juego necesite créditos o cuando haya que revisarlos. La pantalla ya está hecha en el paquete `gramonia_core` (`canon/packages/gramonia_core`): `CreditsScreen`. Un juego no la arma de nuevo: la usa.

```dart
CreditsScreen.show(
  context,
  gameName: 'Caminando por Gramonia',
  version: appVersion,
  background: 'assets/backgrounds/mapa.webp',
  logo: const GameLogo(...), // opcional: si no viene, el nombre con contorno
  coautores: 'Lucía Girotti', // opcional: solo si Iván lo decidió para este juego
  extras: ['Ícono de la manito: Magnific'], // opcional: líneas propias, en chiquito
  openLink: abrirEnElNavegador, // la pone el juego (url_launcher o canal nativo)
  onOpen: music.openCredits, // opcionales: para la música
  onClose: music.closeCredits,
);
```

Si el juego tiene créditos propios, pasalo a `CreditsScreen`. La lista de abajo dice cómo es la pantalla: si hay que cambiarla, se cambia en el paquete, para todos los juegos.

1. Leé `canon/estilo/visual.md` (tipografías y colores) y usá la skill `gramonia-textos`.
2. Una sola pantalla, sin desplazar. Fondo: el mapa o un fondo del juego, oscurecido con negro al 54 % (`Colors.black54`). La barra de arriba, transparente, y la letra, blanca.
3. De arriba hacia abajo, centrado:
   1. El nombre del juego con su logo, en chico.
   2. "Basado en los Cuentos de Gramonia", en cursiva.
   3. Lo central, en grande: "Historia y personajes" (título chico, en el color de acento) y "Iván y Regina Knopoff".
   4. Un botón "Leer los cuentos" que abre https://cuentosdegramonia.substack.com/ en el navegador. Debajo, el link escrito y seleccionable (`SelectableText`), por si no abre.
   5. En chiquito y en gris claro: "Ilustraciones y música hechas con IA (Google Gemini), a partir de los cuentos.", las líneas propias del juego (`extras`, si las hay) y el botón "Ver las licencias" (`showLicensePage`, con el nombre y la versión del juego).
4. Las licencias de las tipografías viajan con la app: los archivos `OFL.txt` y `LICENSE.txt` van en el `pubspec.yaml` del juego como assets, y el juego los registra al arrancar con `registerFontLicenses(nunitoLicense: ..., luckiestGuyLicense: ...)` del paquete. Cada juego pasa solo las de las tipografías que usa (las dos son opcionales).
5. Mientras se ven los créditos suena el tema del final. Al salir, vuelve la música de antes (`onOpen` y `onClose` de `CreditsScreen.show`).
6. Los textos de los créditos son iguales en todos los juegos y están en el paquete (`lib/src/textos_creditos.dart`). Lo propio del juego (nombre, versión, fondo, logo, coautores y extras) entra por parámetros. Extras, también solo los que Iván decidió: en Colores de Gramonia, la atribución del ícono de la manito (Magnific) y la colaboración de Claude en el código. Coautores, solo los que Iván decidió para ese juego: en Gramonia Focus, Lucía Girotti ("Iván y Regina Knopoff y Lucía Girotti"). Si cambia algo de cómo se nombra a los autores, preguntale a Iván: Regi revisa los textos.
7. La función que abre el link la pone el juego (`openLink`): el paquete no depende de `url_launcher`, para no sumarle dependencias a ningún juego. Gramonia Focus y Caminando por Gramonia usan `url_launcher`; Colores de Gramonia, su canal nativo. En los tests se pasa una que no abre nada. El paquete tiene el test que verifica que están los autores, el link y el botón de licencias (`test/credits_screen_test.dart`).
8. `flutter analyze` y `flutter test` sin errores. Commit, push o PR, solo cuando Iván lo pida.
