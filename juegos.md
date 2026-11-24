# Juegos de Gramonia

| Juego | Repo | Línea temporal | Estado |
| --- | --- | --- | --- |
| **Caminando por Gramonia** (gramonia-steps) | https://github.com/Ivanknop/gramonia-steps | Línea de la tormenta | Capítulo 1 publicado (1.2.0) |
| **Colores de Gramonia** (pintar por números) | (por crear) | Línea de los colores | En diseño |

## Qué aportó cada uno

### Caminando por Gramonia
Se avanza caminando en la vida real. Aportó: Sofía como protagonista y su caperuza lila, la abuelita, Papá, el Hada Madrina, los dragones, el Lobo de la tienda, el viejo marinero, el Muelle, Mututu despierto y su tormenta, la Pluma del Rocanón, el hormigués.

### Colores de Gramonia
Pintar por números. Mututu robó los colores a cuadros de toda índole; cada cuadro completado revela una pieza de un bioma de Gramonia (ver `universo/lugares.md`).

## Stack común

Lo que comparten los juegos, para que se parezcan por dentro:

- Flutter (Dart), solo Android, sin servidor: todo se guarda en el celular. APK compartido por link.
- Devcontainer con Flutter + Android SDK de línea de comandos + JDK 17, sin Android Studio.
- Todos los textos visibles en `lib/data/textos.dart`. Cifras e `id` en un archivo de datos en `lib/data/`.
- Lógica en Dart puro con tests. Antes de terminar una tarea: `flutter analyze` y `flutter test`.
- Las partidas nunca se pierden en una actualización: `GameSave.version` y migración con test.
- Nunca subir la keystore ni `key.properties`.
- **Próximo paso:** un paquete Dart `gramonia_core` con lo que hoy está en gramonia-steps y sirve a todos (tema, `OutlinedText`, diálogos, variantes de género, música).
