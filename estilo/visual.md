# Estilo visual

## Tipografías (en `assets/fuentes/`, incluidas en las apps, funcionan sin conexión)

- **Luckiest Guy**: títulos, logo, nombres de lugares, "Continuará...". Licencia Apache 2.0. Tiene un solo peso: no usar negrita.
- **Nunito** (400, 700, 800, itálica): textos, diálogos, botones y números. Licencia SIL OFL 1.1.
- Las licencias van en la pantalla de Créditos → Licencias.
- **Colores de Gramonia** tiene estética propia (decidido por Iván, 2026-12-13): botones lila redondos con letra Roboto y títulos con degradado lila, sin Nunito ni `gameTheme`. Usa Luckiest Guy para títulos y los créditos comunes.

## Colores

- Tema de Flutter a partir de `Colors.teal`.
- Títulos sobre ilustraciones: texto con contorno marrón oscuro `#3B2A14` (grosor 6) y sombra suave (`OutlinedText` en gramonia-steps).
- Fondo del ícono: celeste `#60AFE1`.

## Ilustraciones

- Generadas con Google Gemini a partir de los cuentos (va en los créditos).
- Personajes: fondo transparente, WebP. Animados: WebP animado (desde GIF). Están en `assets/personajes/`.
- Fondos de lugares: WebP vertical para celular.
- Nombre de archivo = `id` del personaje o lugar, en minúscula y con guion bajo.

### Prompt base para Gemini

Así todos los dibujos tienen el mismo estilo (de gramonia-steps):

- **Personajes:** ilustración de cuento infantil, estilo cartoon tierno, contorno marrón oscuro, textura suave de lápiz de color, colores cálidos, cuerpo entero, fondo blanco liso, sin texto.
- **Objetos:** ícono de cuento infantil, cartoon, contorno oscuro grueso, textura de lápiz de color, brillo dorado suave alrededor y algunos destellos, centrado, fondo blanco liso, sin texto. Se ve chico en el celular: formas simples y claras.
- **Fondos:** ilustración vertical de cuento infantil para celular (9:16), estilo cartoon pintado, contorno marrón suave, colores cálidos y luminosos, sin personajes, sin texto.
- Adjuntá con cada prompt un dibujo de referencia del mismo tipo (un personaje, un objeto o un fondo que ya esté).
- Personajes y objetos se piden con fondo blanco liso: `canon/tool/convert_art.py` lo saca. Si el dibujo sale con texto o letras, pedilo de nuevo "sin texto".

## Créditos

- Igual en todos los juegos: una sola pantalla sobre el mapa oscurecido, con los autores en grande y el link a los cuentos. El detalle está en la skill `gramonia-creditos`.

## Música

- Loops en OGG, generados con Gemini. En gramonia-steps: intro, aventura, tensión y final.
- Para loops, pedirle a Gemini temas de 2 o 3 minutos, parejos: mismo tempo e instrumentos todo el tema, sin intro ni final. Así `canon/tool/make_loops.py` encuentra un buen corte.
- **(a confirmar: Iván lo agrega)**: el prompt base que se usa en Gemini para la música.
