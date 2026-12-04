---
name: gramonia-limpiar-codigo
description: Limpiar el código de un juego de Gramonia sin cambiar lo que hace: comentarios de más, archivos de testeo que sobran y tests o funciones repetidas.
---

# Limpiar el código

Usala cuando Iván pida "limpiá los comentarios", "borrá lo que sobra de testeo", "unificá tests" o todo junto. Cada parte se puede hacer sola.

## Reglas para todo

- Comportamiento cero: el juego hace lo mismo antes y después. `flutter analyze` y `flutter test` sin errores antes de empezar y después de cada cambio.
- Nunca se pierde la partida: no se tocan `GameSave`, sus migraciones, los `id` guardados ni los tests que cargan partidas de versiones viejas.
- Commits chicos y en español, uno por cambio. Commit, push o PR, solo cuando Iván lo pida.
- Lo que esté dentro de `canon/` no se toca desde acá. Va en commits del repo del canon, nunca mezclados con los del juego.
- Para borrar archivos que están en git o mover algo al canon, primero mostrale la lista a Iván y esperá su ok.

## Comentarios

1. Corré `python3 -I canon/skills/gramonia-limpiar-codigo/comentarios.py` (por defecto revisa `lib test tool`; se le pueden pasar otras carpetas). Lista los bloques de comentario de más de 200 caracteres, con el archivo, la línea y el largo. Si no encuentra ninguno, sale con código 0.
2. Solo se comenta lo que define un modelo de datos: la clase y sus campos, con `///`. En el resto del código, si un comentario explica qué hace un bloque, poné un nombre de función o de variable claro y borrá el comentario.
3. Ningún bloque de comentario puede pasar los 200 caracteres. Se cuentan todas las líneas seguidas, sin las barras ni los espacios del principio. Si hace falta explicar más, va a `docs/codigo.md`, que sí va a git (el resto de `docs/` queda solo en la compu). Si el archivo no existe, crealo.
4. Se quedan siempre: `// ignore:` y `// ignore_for_file:`, los textos que pide una licencia y los comentarios de modelo de hasta 200 caracteres.
5. Si un comentario guarda algo pendiente o una decisión ("REVISAR CON REGI", "a confirmar", un TODO), antes de borrarlo pasalo a `docs/pendientes.md`, con el archivo de donde salió. Si el archivo no existe, crealo.
6. Vale para `lib/`, `test/` y `tool/`: Dart, Python y shell.
7. Al terminar, el script tiene que salir con código 0.

## Archivos de testeo que sobran

1. Buscá candidatos con `git ls-files` y `git status --ignored`:
   - scripts sueltos de prueba, salidas de tests, capturas;
   - copias (`*.orig`, `*.bak`, `*_old.*`, `*copy*`);
   - tests que no corren (fuera de `test/` o sin `main`);
   - herramientas de `tool/` que no nombran ni el `CLAUDE.md`, ni el `README` ni nada de `docs/`.
2. Para cada candidato, buscá su nombre en todo el repo, en `pubspec.yaml` y en `.devcontainer/` (`git grep -n nombre`). Si algo lo usa, no sobra.
3. Nunca son candidatos: `arte/`, `docs/`, los `assets/` en uso, la keystore, `.devcontainer/android-keys/`, `test/fakes/` y nada de `canon/`.
4. Mostrale a Iván la lista, con por qué sobra cada uno. Los que no están en git también van en la lista, aunque se puedan borrar sin su ok.
5. Borrá los que estén en git solo con el ok de Iván.

## Unificar tests y funciones

1. Antes de tocar tests, corré `flutter test --coverage` y anotá el total de líneas cubiertas: la suma de los `LH:` de `coverage/lcov.info` (`grep '^LH:' coverage/lcov.info | cut -d: -f2 | paste -sd+ | bc`).
2. Tests que prueban lo mismo con datos distintos: armá una tabla de casos con un `for` (`for (final c in casos) test('... ${c.nombre}', ...)`).
3. Tests de una o dos líneas de la misma unidad: juntalos en un `group`. Si hay armados repetidos, llevalos a `setUp` o a `test/fakes/`. Si un test repite exactamente lo que ya prueba otro, se borra.
4. No se unifican ni se tocan los tests de partidas de versiones viejas ni los de migración de `GameSave`: cada versión tiene su test propio.
5. Funciones casi iguales, que cambian en un valor o en un paso: unificalas con un parámetro o armándolas con funciones chicas. Las cifras siguen en el archivo de datos (`lib/data/`), nunca dentro de la lógica.
6. Después de cada cambio: `flutter analyze`, `flutter test --coverage` y volvé a sumar los `LH:`. Si la cobertura baja, deshacé ese cambio.
7. Un cambio por commit, con analyze y test en verde en cada uno.
