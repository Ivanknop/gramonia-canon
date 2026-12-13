/// Textos de los créditos, iguales en todos los juegos (skill
/// gramonia-creditos). Si cambia cómo se nombra a los autores, preguntale a
/// Iván: Regi revisa los textos.
library;

const creditosBoton = 'Créditos';
const creditosSubtitulo = 'Basado en los Cuentos de Gramonia';

/// Lo central de los créditos, en grande.
const creditosHistoriaTitulo = 'Historia y personajes';
const creditosHistoria = 'Iván y Regina Knopoff';

/// Los autores, con los coautores propios de un juego si los tiene (Iván
/// decide quién va en cada juego).
String creditosHistoriaCon(String? coautores) =>
    coautores == null ? creditosHistoria : '$creditosHistoria y $coautores';

const creditosBlog = 'https://cuentosdegramonia.substack.com/';
const creditosBlogBoton = 'Leer los cuentos';

/// Abajo, en chiquito.
const creditosIA =
    'Ilustraciones y música hechas con IA (Google Gemini), a partir de los '
    'cuentos.';
const creditosLicencias = 'Ver las licencias';

/// La versión, como se ve en la pantalla de licencias.
String creditosVersion(String version) => 'v$version';
