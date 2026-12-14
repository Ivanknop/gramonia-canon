import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gramonia_core/gramonia_core.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('títulos en Luckiest Guy; textos, botones y números en Nunito', () {
    final t = gameTheme().textTheme;
    for (final s in [
      t.displayLarge,
      t.displayMedium,
      t.displaySmall,
      t.headlineLarge,
      t.headlineMedium,
      t.headlineSmall,
    ]) {
      expect(s!.fontFamily, titleFont);
      expect(s.fontWeight, FontWeight.w400); // Sin negrita sintética.
    }
    for (final s in [
      t.titleLarge,
      t.titleMedium,
      t.bodyLarge,
      t.bodyMedium,
      t.labelLarge,
    ]) {
      expect(s!.fontFamily, textFont);
    }
    expect(t.labelLarge!.fontWeight, FontWeight.w800); // Botones.
  });

  test('los nombres de familia que declara cada juego', () {
    expect(titleFont, 'LuckiestGuy');
    expect(textFont, 'Nunito');
  });

  test('el color base se puede cambiar', () {
    final teal = gameTheme().colorScheme.primary;
    final red = gameTheme(seed: Colors.red).colorScheme.primary;
    expect(red, isNot(teal));
  });

  testWidgets('OutlinedText: el texto y su contorno', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: OutlinedText('Gramonia', style: TextStyle(fontSize: 20)),
      ),
    );
    expect(find.text('Gramonia'), findsNWidgets(2));
  });

  testWidgets('las licencias de las tipografías salen de las rutas que '
      'pasa el juego', (tester) async {
    const nunito = 'fuentes/Nunito/OFL.txt';
    const luckiest = 'fuentes/LuckiestGuy/LICENSE.txt';
    final pedidos = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMessageHandler(
      'flutter/assets',
      (message) async {
        final key = utf8.decode(message!.buffer.asUint8List());
        pedidos.add(key);
        return ByteData.sublistView(utf8.encode('Licencia de $key'));
      },
    );
    registerFontLicenses(nunitoLicense: nunito, luckiestGuyLicense: luckiest);
    final names = <String>{};
    await tester.runAsync(() async {
      await for (final entry in LicenseRegistry.licenses) {
        names.addAll(entry.packages);
      }
    });
    expect(names, containsAll(['Nunito', 'Luckiest Guy']));
    expect(pedidos, containsAll([nunito, luckiest]));
  });

  testWidgets('un juego puede registrar solo las tipografías que usa', (
    tester,
  ) async {
    const luckiest = 'solo/LuckiestGuy/LICENSE.txt';
    final pedidos = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMessageHandler(
      'flutter/assets',
      (message) async {
        final key = utf8.decode(message!.buffer.asUint8List());
        pedidos.add(key);
        return ByteData.sublistView(utf8.encode('Licencia de $key'));
      },
    );
    registerFontLicenses(luckiestGuyLicense: luckiest);
    await tester.runAsync(() async {
      await for (final _ in LicenseRegistry.licenses) {}
    });
    expect(pedidos, contains(luckiest));
    expect(pedidos.where((p) => p.startsWith('solo/')), [luckiest]);
  });
}
