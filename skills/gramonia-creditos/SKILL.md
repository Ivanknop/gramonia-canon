---
name: gramonia-creditos
description: Armar o revisar la pantalla de créditos de un juego de Gramonia, para que sea igual en todos los juegos.
---

# Pantalla de créditos

Usala cuando un juego necesite créditos o cuando haya que revisarlos. El modelo es la de gramonia-steps (`lib/ui/credits_screen.dart`). Si el juego ya tiene créditos, revisalos con esta lista; si no, armalos así.

1. Leé `canon/estilo/visual.md` (tipografías y colores) y usá la skill `gramonia-textos`.
2. Una sola pantalla, sin desplazar. Fondo: el mapa o un fondo del juego, oscurecido con negro al 54 % (`Colors.black54`). La barra de arriba, transparente, y la letra, blanca.
3. De arriba hacia abajo, centrado:
   1. El nombre del juego con su logo, en chico.
   2. "Basado en los Cuentos de Gramonia", en cursiva.
   3. Lo central, en grande: "Historia y personajes" (título chico, en el color de acento) y "Iván y Regina Knopoff".
   4. Un botón "Leer los cuentos" que abre https://cuentosdegramonia.substack.com/ en el navegador. Debajo, el link escrito y seleccionable (`SelectableText`), por si no abre.
   5. En chiquito y en gris claro: "Ilustraciones y música hechas con IA (Google Gemini), a partir de los cuentos." y el botón "Ver las licencias" (`showLicensePage`, con el nombre y la versión del juego).
4. Las licencias de las tipografías viajan con la app: los archivos `OFL.txt` y `LICENSE.txt` van en `pubspec.yaml` como assets y se registran con `LicenseRegistry.addLicense`.
5. Mientras se ven los créditos suena el tema del final. Al salir, vuelve la música de antes.
6. Todos los textos en `lib/data/textos.dart`. Si cambia algo de cómo se nombra a los autores, preguntale a Iván: Regi revisa los textos.
7. La función que abre el link se puede inyectar (un parámetro con valor por defecto), para testear sin navegador. Tiene que haber un test que verifique que están los autores, el link y el botón de licencias.
8. `flutter analyze` y `flutter test` sin errores. Commit, push o PR, solo cuando Iván lo pida.
