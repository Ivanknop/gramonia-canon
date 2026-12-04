import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:gramonia_core/testing.dart';

/// Una partida de juguete, con tres versiones:
/// 1: el nombre; 2: suma monedas; 3: suma la mascota.
class _Partida {
  const _Partida({required this.nombre, this.monedas = 0, this.mascota});

  static const version = 3;

  final String nombre;
  final int monedas;
  final String? mascota;

  String encode() => jsonEncode({
    'version': version,
    'nombre': nombre,
    'monedas': monedas,
    'mascota': mascota,
  });

  /// Lo que existe desde una versión se lee con >=, nunca con ==, y si
  /// falta, con un valor por defecto.
  static _Partida decode(String json) {
    final m = jsonDecode(json) as Map<String, dynamic>;
    final v = m['version'] as int;
    return _Partida(
      nombre: m['nombre'] as String,
      monedas: v >= 2 ? m['monedas'] as int? ?? 0 : 0,
      mascota: v >= 3 ? m['mascota'] as String? : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is _Partida &&
      other.nombre == nombre &&
      other.monedas == monedas &&
      other.mascota == mascota;

  @override
  int get hashCode => Object.hash(nombre, monedas, mascota);
}

void main() {
  final partidas = testPartidasGuardadas<_Partida>(
    desde: 1,
    versionActual: _Partida.version,
    leer: _Partida.decode,
    guardar: (p) => p.encode(),
  );

  test('devuelve las partidas, para tests propios de cada juego', () {
    expect(partidas.keys, containsAll(['v1.json', 'v3_con_mascota.json']));
    final v3 = _Partida.decode(partidas['v3_con_mascota.json']!);
    expect(v3.mascota, 'delfin');
    expect(_Partida.decode(partidas['v1.json']!).monedas, 0);
  });
}
