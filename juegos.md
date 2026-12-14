# Juegos de Gramonia

| Juego | Repo | Línea temporal | Estado |
| --- | --- | --- | --- |
| **Caminando por Gramonia** (gramonia-steps) | https://github.com/Ivanknop/gramonia-steps | Línea de la tormenta | Capítulos 1 y 2 publicados (1.3.1) |
| **Colores de Gramonia** (pintar por números) | https://github.com/Ivanknop/gramonia-color | Línea de los colores | Publicado (1.2.0) |
| **Gramonia Focus** (app de concentración) | https://github.com/Ivanknop/gramonia-focus | Línea de los cuentos | En desarrollo (0.3.0) |

## Qué aportó cada uno

### Caminando por Gramonia
Se avanza caminando en la vida real. Aportó: Sofía como protagonista y su caperuza lila, la abuelita, Papá, el Hada Madrina, los dragones, el Lobo de la tienda, el viejo marinero, el Muelle, Mututu despierta y su tormenta, la Pluma del Rocanón, el hormigués.

### Colores de Gramonia
Pintar por números. Mututu robó los colores a cuadros de toda índole; cada cuadro completado revela una pieza de un bioma de Gramonia (ver `universo/lugares.md`).

Aportó (todo **(a confirmar)**): cuadros de los cuentos (el Árbol Mágico de noche, el cumpleaños del Rocanón en el Árbol, el Pozo Sanador, Todos los caminos, Cleo quiere dormir, Timoteo y su caperuza, la Caperucita pirata, el Rocanón en la copa, León y Kiribiki, Alma y sus alas); Alma en la Montaña Dragón (confirmado por Iván); la casa de la abuelita en la Tierra de las Caperucitas y el refugio de Papá en la Ciudad (decidido por Iván), y el cumpleaños del Rocanón en el Bosque Mágico (decidido por Iván); la Ciudad linda con el Muelle; el Pozo Sanador ubicado en el Bosque Mágico; la Caperucita pirata. También: Gobi, el Lobito Guardián; la Tierra de las Caperucitas, el Reino Helado, la Costa y el Mercado nocturno; las SirenHadas de la Isla Violeta, los duendecitos de las Islas Arcoíris y las hormiguitas Juana y Lautaro.

### Gramonia Focus
App de concentración. Elegís cuántos minutos te concentrás, las apps que elijas descansan, y cada sesión le da a Magalí cosas para las aventuras de Gramonia. La primera aventura es la torta de cumpleaños del Rocanón, del cuento "El cumpleaños más esperado". Aportó: Magalí como protagonista, la Línea de los cuentos (el presente) y el cuento pasado al canon (Anita, Vaca y Toro, Mono, las Hadas, los Animales, las SirenHadas, el Lobo del Desierto, los Lobos del Río y de la Laguna, los Ancianos).

## Stack común

Lo que comparten los juegos, para que se parezcan por dentro:

- Flutter (Dart), solo Android, sin servidor: todo se guarda en el celular. APK compartido por link.
- Devcontainer con Flutter + Android SDK de línea de comandos + JDK 17, sin Android Studio.
- Carpetas de `assets/`, iguales en todos los juegos y en castellano: `personajes/`, `objetos/`, `fondos/`, `lugares/` (pantallas de llegada), `musica/` y `sonidos/`. Los dibujos de `arte/` (fuera de git) van en carpetas con los mismos nombres. Así sirven las herramientas de `canon/tool/` sin copiarlas.
- Todos los textos visibles en `lib/data/textos.dart`, salvo los de los créditos, que son iguales en todos los juegos y vienen en `gramonia_core`. Cifras e `id` en un archivo de datos en `lib/data/`.
- Lógica en Dart puro con tests. Antes de terminar una tarea: `flutter analyze` y `flutter test`.
- Las partidas nunca se pierden en una actualización: `GameSave.version` y migración con test.
  - En `GameSave.decode`, lo que existe desde una versión se lee con `>=` (por ejemplo `if (version >= 9)`), nunca con `==`. Con `==`, la 1.3.1 de gramonia-steps habría borrado el capítulo 2 de las partidas de la 1.3.0.
  - Cada versión nueva de `GameSave` guarda una partida real, guardada por la app nueva, en `test/fixtures/partidas/vN.json`. Un test exige que haya una por cada versión y revisa que cada una se abra igual con cualquier versión más nueva. Esos tests no se borran nunca.
- APK de release: `bash canon/tool/build_apk.sh release [nombre]`, desde la raíz del juego (no `flutter build apk` a mano). Deja en `apk/` el de 64 bits (`app-<juego>-<versión>-release.apk`), que se sube al release, y el de 32 bits (`-release-32bits.apk`); para probar, `debug`. El nombre sale del `name:` de `pubspec.yaml`, con `_` cambiado por `-`; el segundo argumento lo reemplaza. **Siempre con `--split-per-abi` (el script lo pone), desde la primera versión:** le suma 2000 al código de versión del APK de 64 bits. Si una versión sale con la opción y la siguiente sin ella, el código baja y Android no deja actualizar ("paquete no válido"). Pasó en gramonia-steps 1.2.1.
- Reloj inyectable: la hora sale de un `Clock` (`SystemClock` en la app, uno fijo en los tests), nunca de `DateTime.now()` suelto en la lógica. Los días se guardan como texto `aaaa-mm-dd` (`dateKey`), en hora local. Así se pueden probar el cambio de día, las rachas y los bonos.
- Nunca subir la keystore ni `key.properties`.
- Paquete Dart `gramonia_core`, en `packages/gramonia_core/` del canon. Cada juego lo suma con `gramonia_core: path: canon/packages/gramonia_core` (ver su README).
  - Ya tiene: `Clock` y `dateKey`; género y nombre (`Genero`, `conGenero`, `paraQuienJuega`…); el tema y `OutlinedText`; la pantalla de créditos; y, para los tests, `testPartidasGuardadas` (`package:gramonia_core/testing.dart`).
  - Falta (sigue en gramonia-steps; llega cuando el segundo juego lo pida): diálogos y `Linea`, `Panel`, `GameImage` y demás widgets, música.

### Trampas conocidas

- Las filas tocables (`ListTile`) adentro de un recuadro con fondo (`Container` con `color` o `decoration`) necesitan un `Material` transparente en el medio. Si no, no se ve el efecto al tocar.
- En los tests, los avisos que aparecen o se van con fundido se esperan con `pumpAndSettle()`, no con un solo `pump()`.
