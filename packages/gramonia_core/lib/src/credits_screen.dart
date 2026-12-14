import 'package:material_ui/material_ui.dart';

import 'textos_creditos.dart';
import 'theme.dart';

/// Abre un link afuera de la app (en el navegador). La pone cada juego (por
/// ejemplo con url_launcher o con un canal nativo propio): así el paquete no
/// suma dependencias a los juegos.
typedef LinkOpener = Future<bool> Function(Uri link);

/// Créditos, iguales en todos los juegos (skill gramonia-creditos): el
/// juego, los autores y el link a los cuentos, en una sola pantalla.
class CreditsScreen extends StatelessWidget {
  const CreditsScreen({
    super.key,
    required this.gameName,
    required this.version,
    required this.background,
    this.logo,
    this.coautores,
    this.extras = const [],
    required this.openLink,
  });

  /// El nombre del juego (arriba y en la pantalla de licencias).
  final String gameName;

  /// La versión del juego, por ejemplo `1.3.1`.
  final String version;

  /// Un fondo del juego (asset), por ejemplo el mapa. Se ve oscurecido.
  final String background;

  /// El logo del juego, en chico. Si no viene, el nombre con contorno.
  final Widget? logo;

  /// Quienes escribieron la historia de este juego con Iván y Regina, si
  /// los hay (por ejemplo `Lucía Girotti` en Gramonia Focus).
  final String? coautores;

  /// Líneas propias del juego, en chiquito, debajo de lo de la IA (por
  /// ejemplo, la atribución de un ícono). Solo las que Iván decidió.
  final List<String> extras;

  /// Abre el link a los cuentos en el navegador.
  final LinkOpener openLink;

  /// Abre los créditos encima de la pantalla actual. [onOpen] y [onClose]
  /// son para la música (el tema del final mientras se ven).
  static Future<void> show(
    BuildContext context, {
    required String gameName,
    required String version,
    required String background,
    Widget? logo,
    String? coautores,
    List<String> extras = const [],
    required LinkOpener openLink,
    VoidCallback? onOpen,
    VoidCallback? onClose,
  }) {
    onOpen?.call();
    return Navigator.of(context)
        .push(
          MaterialPageRoute<void>(
            builder: (_) => CreditsScreen(
              gameName: gameName,
              version: version,
              background: background,
              logo: logo,
              coautores: coautores,
              extras: extras,
              openLink: openLink,
            ),
          ),
        )
        .whenComplete(() => onClose?.call());
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(creditosBoton),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            background,
            fit: BoxFit.cover,
            // Si el dibujo no está, queda el fondo negro.
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
          const ColoredBox(color: Colors.black54),
          // Todo en una sola pantalla, sin desplazar.
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    logo ?? _NameLogo(gameName),
                    const SizedBox(height: 4),
                    Text(
                      creditosSubtitulo,
                      textAlign: TextAlign.center,
                      style: text.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 28),
                    // Lo central: quién inventó la historia.
                    Text(
                      creditosHistoriaTitulo,
                      textAlign: TextAlign.center,
                      style: text.labelLarge?.copyWith(
                        color: colors.primaryContainer,
                      ),
                    ),
                    Text(
                      creditosHistoriaCon(coautores),
                      textAlign: TextAlign.center,
                      style: text.titleLarge?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () => openLink(Uri.parse(creditosBlog)),
                      icon: const Icon(Icons.menu_book),
                      label: const Text(creditosBlogBoton),
                    ),
                    const SizedBox(height: 4),
                    // El link escrito, por si no se puede abrir el navegador.
                    SelectableText(
                      creditosBlog,
                      textAlign: TextAlign.center,
                      style: text.bodySmall?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 28),
                    // En chiquito: lo de la IA y las licencias.
                    Text(
                      creditosIA,
                      textAlign: TextAlign.center,
                      style: text.bodySmall?.copyWith(color: Colors.white70),
                    ),
                    for (final extra in extras)
                      Text(
                        extra,
                        textAlign: TextAlign.center,
                        style: text.bodySmall?.copyWith(color: Colors.white70),
                      ),
                    TextButton(
                      style: TextButton.styleFrom(
                        // Sin fondo, aunque el tema del juego les ponga uno.
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white70,
                        textStyle: text.bodySmall,
                        visualDensity: VisualDensity.compact,
                      ),
                      onPressed: () => showLicensePage(
                        context: context,
                        applicationName: gameName,
                        applicationVersion: creditosVersion(version),
                      ),
                      child: const Text(creditosLicencias),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// El nombre del juego con contorno, en chico (cuando no hay logo).
class _NameLogo extends StatelessWidget {
  const _NameLogo(this.name);

  final String name;

  @override
  Widget build(BuildContext context) {
    return OutlinedText(
      name,
      style: Theme.of(context).textTheme.headlineMedium!
          .copyWith(color: const Color(0xFFFFE08A), height: 1.1),
    );
  }
}
