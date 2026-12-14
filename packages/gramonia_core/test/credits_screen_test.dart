import 'package:flutter_test/flutter_test.dart';
import 'package:gramonia_core/gramonia_core.dart';
import 'package:material_ui/material_ui.dart';

/// En los tests no hay navegador.
Future<bool> _sinNavegador(Uri link) async => true;

void main() {
  Widget app(Widget home) => MaterialApp(theme: gameTheme(), home: home);

  testWidgets('el juego, los autores, el link y el botón de licencias', (
    tester,
  ) async {
    final opened = <Uri>[];
    await tester.pumpWidget(
      app(
        CreditsScreen(
          gameName: 'Juego de prueba',
          version: '0.1.0',
          background: 'assets/no_esta.webp',
          openLink: (link) async {
            opened.add(link);
            return true;
          },
        ),
      ),
    );
    // Sin logo: el nombre con contorno (dos textos, el trazo y el relleno).
    expect(find.text('Juego de prueba'), findsNWidgets(2));
    // Todo entra en una sola pantalla: no hay nada para desplazar.
    expect(find.byType(ListView), findsNothing);
    expect(find.byType(SingleChildScrollView), findsNothing);
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    for (final texto in [
      creditosSubtitulo,
      creditosHistoriaTitulo,
      creditosHistoria,
      creditosBlogBoton,
      creditosBlog,
      creditosIA,
      creditosLicencias,
    ]) {
      expect(find.text(texto), findsOneWidget, reason: texto);
      expect(
        tester.getRect(find.text(texto)).bottom,
        lessThanOrEqualTo(screen.height),
        reason: texto,
      );
    }

    await tester.tap(find.text(creditosBlogBoton));
    expect(opened, [Uri.parse(creditosBlog)]);

    await tester.tap(find.text(creditosLicencias));
    await tester.pumpAndSettle();
    expect(find.byType(LicensePage), findsOneWidget);
    expect(find.text('Juego de prueba'), findsWidgets);
    expect(find.text(creditosVersion('0.1.0')), findsOneWidget);
  });

  testWidgets('con coautores, van después de Iván y Regina', (tester) async {
    await tester.pumpWidget(
      app(
        const CreditsScreen(
          gameName: 'Juego de prueba',
          version: '0.1.0',
          background: 'assets/no_esta.webp',
          coautores: 'Lucía Girotti',
          openLink: _sinNavegador,
        ),
      ),
    );
    expect(find.text('Iván y Regina Knopoff y Lucía Girotti'), findsOneWidget);
  });

  testWidgets('con logo, se usa ese', (tester) async {
    await tester.pumpWidget(
      app(
        const CreditsScreen(
          gameName: 'Juego de prueba',
          version: '0.1.0',
          background: 'assets/no_esta.webp',
          logo: Text('LOGO'),
          openLink: _sinNavegador,
        ),
      ),
    );
    expect(find.text('LOGO'), findsOneWidget);
    expect(find.text('Juego de prueba'), findsNothing);
  });

  testWidgets('las líneas propias del juego, en chiquito y en una sola '
      'pantalla', (tester) async {
    const extras = ['Ícono de la manito: Magnific', 'Código: con Claude'];
    await tester.pumpWidget(
      app(
        const CreditsScreen(
          gameName: 'Juego de prueba',
          version: '0.1.0',
          background: 'assets/no_esta.webp',
          extras: extras,
          openLink: _sinNavegador,
        ),
      ),
    );
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    for (final extra in extras) {
      expect(find.text(extra), findsOneWidget, reason: extra);
      expect(
        tester.getRect(find.text(extra)).bottom,
        lessThanOrEqualTo(screen.height),
        reason: extra,
      );
    }
  });

  testWidgets('show: avisa al abrir y al cerrar (para la música)', (
    tester,
  ) async {
    final eventos = <String>[];
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => CreditsScreen.show(
              context,
              gameName: 'Juego de prueba',
              version: '0.1.0',
              background: 'assets/no_esta.webp',
              openLink: _sinNavegador,
              onOpen: () => eventos.add('abrir'),
              onClose: () => eventos.add('cerrar'),
            ),
            child: const Text('Créditos del juego'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Créditos del juego'));
    await tester.pumpAndSettle();
    expect(find.byType(CreditsScreen), findsOneWidget);
    expect(eventos, ['abrir']);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(CreditsScreen), findsNothing);
    expect(eventos, ['abrir', 'cerrar']);
  });
}
