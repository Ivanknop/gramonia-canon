# Estilo visual

## Tipografías (en `assets/fuentes/`, incluidas en las apps, funcionan sin conexión)

- **Luckiest Guy**: títulos, logo, nombres de lugares, "Continuará...". Licencia Apache 2.0. Tiene un solo peso: no usar negrita.
- **Nunito** (400, 700, 800, itálica): textos, diálogos, botones y números. Licencia SIL OFL 1.1.
- Las licencias van en la pantalla de Créditos → Licencias.

## Colores

- Tema de Flutter a partir de `Colors.teal`.
- Títulos sobre ilustraciones: texto con contorno marrón oscuro `#3B2A14` (grosor 6) y sombra suave (`OutlinedText` en gramonia-steps).
- Fondo del ícono: celeste `#60AFE1`.

## Ilustraciones

- Generadas con Google Gemini a partir de los cuentos (va en los créditos).
- Personajes: fondo transparente, WebP. Animados: WebP animado (desde GIF). Están en `assets/personajes/`.
- Fondos de lugares: WebP vertical para celular.
- Nombre de archivo = `id` del personaje o lugar, en minúscula y con guion bajo.
- **(a completar)**: el prompt base que se usa en Gemini para que todos los dibujos tengan el mismo estilo.

## Créditos

- Igual en todos los juegos: una sola pantalla sobre el mapa oscurecido, con los autores en grande y el link a los cuentos. El detalle está en la skill `gramonia-creditos`.

## Música

- Loops en OGG, generados con Gemini. En gramonia-steps: intro, aventura, tensión y final.
- Para loops, pedirle a Gemini temas de 2 o 3 minutos, parejos: mismo tempo e instrumentos todo el tema, sin intro ni final. Así `canon/tool/make_loops.py` encuentra un buen corte.
- **(a completar)**: el prompt base que se usa en Gemini para la música.
