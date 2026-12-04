/// Ayuda para los tests de cada juego. Se importa aparte, solo desde test/:
/// `import 'package:gramonia_core/testing.dart';`
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Arma los tests de las partidas reales guardadas por cada versión de
/// `GameSave` (una por versión, en [carpeta], por ejemplo `v9_cap2.json`).
///
/// - Hay una partida de cada versión, de [desde] a [versionActual].
/// - Cada una se abre igual con cualquier versión más nueva (así lo nuevo se
///   lee con `>=` y no con `==`).
/// - Guardada de nuevo, no cambia.
///
/// [leer] y [guardar] son `GameSave.decode` y `encode` del juego; la partida
/// tiene que tener `==`. [campoVersion] es donde el JSON guarda la versión.
/// Para probar las versiones más nuevas solo se cambia el número: [leer]
/// tiene que aguantar que falte un campo (con un valor por defecto).
/// Devuelve las partidas (nombre de archivo → JSON), para tests propios.
/// Estos tests no se borran nunca.
Map<String, String> testPartidasGuardadas<T>({
  String carpeta = 'test/fixtures/partidas',
  required int desde,
  required int versionActual,
  required T Function(String json) leer,
  required String Function(T partida) guardar,
  String campoVersion = 'version',
}) {
  final dir = Directory(carpeta);
  final files = <String, String>{
    if (dir.existsSync())
      for (final f in dir.listSync().whereType<File>())
        if (f.path.endsWith('.json'))
          f.uri.pathSegments.last: f.readAsStringSync(),
  };

  int versionDe(String json) =>
      (jsonDecode(json) as Map<String, dynamic>)[campoVersion] as int;

  String conVersion(String json, int version) => jsonEncode(
    (jsonDecode(json) as Map<String, dynamic>)..[campoVersion] = version,
  );

  group('partidas guardadas de cada versión ($carpeta)', () {
    test('hay una de cada versión desde la $desde hasta la $versionActual', () {
      expect(
        files.values.map(versionDe).toSet(),
        containsAll([for (var v = desde; v <= versionActual; v++) v]),
        reason:
            'Al subir GameSave.version, guardá una partida real con la app '
            'nueva en $carpeta/vN.json.',
      );
    });

    for (final MapEntry(key: name, value: json) in files.entries) {
      test('$name se abre igual con cualquier versión más nueva', () {
        final partida = leer(json);
        final guardada = versionDe(json);
        for (final v in {
          guardada + 1,
          versionActual,
          versionActual + 1,
          99,
        }) {
          if (v < guardada) continue;
          expect(leer(conVersion(json, v)), partida, reason: 'v$v');
        }
      });

      test('$name guardada de nuevo, no cambia', () {
        final partida = leer(json);
        expect(leer(guardar(partida)), partida);
      });
    }
  });
  return files;
}
