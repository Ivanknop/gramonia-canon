#!/usr/bin/env bash
# Crea un juego nuevo de Gramonia a partir de plantilla/.
set -euo pipefail

CANON_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLANTILLA_DIR="$CANON_DIR/plantilla"

uso() {
  cat <<'EOF'
Uso:
  bash nuevo-proyecto.sh <nombre> <ruta> <linux|windows> [org]

Crea un juego nuevo de Gramonia en <ruta>/<nombre>, a partir de la
plantilla del canon (devcontainer, .gitignore, CLAUDE.md).

  nombre   Minúsculas, números y guiones. Empieza con letra.
           Ejemplo: colores-de-gramonia
  ruta     Carpeta donde se crea <ruta>/<nombre>.
  os       Sistema de la compu donde vas a programar: linux o windows.
           El devcontainer siempre es Linux; esto solo cambia cosas de
           afuera del contenedor (finales de línea, symlinks).
  org      Opcional. Dominio para el applicationId de Android
           (ejemplo: ar.knopoff). Si no lo pasás, se pregunta en la
           terminal. El applicationId no se puede cambiar después de
           publicar la app.

Ejemplos:
  bash nuevo-proyecto.sh colores-de-gramonia ~/Informatica/apps linux ar.knopoff
  bash nuevo-proyecto.sh colores-de-gramonia ~/Informatica/apps windows
EOF
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  uso
  exit 0
fi

if [ $# -lt 3 ]; then
  uso >&2
  exit 1
fi

NOMBRE="$1"
RUTA="$2"
OS="$3"
ORG="${4:-}"

if ! [[ "$NOMBRE" =~ ^[a-z][a-z0-9-]*$ ]]; then
  echo "Error: el nombre '$NOMBRE' no es válido." >&2
  echo "Tiene que ser minúsculas, números y guiones, y empezar con una letra (ejemplo: colores-de-gramonia)." >&2
  exit 1
fi

if [ "$OS" != "linux" ] && [ "$OS" != "windows" ]; then
  echo "Error: el sistema operativo tiene que ser 'linux' o 'windows', no '$OS'." >&2
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "Error: necesitás tener git instalado." >&2
  exit 1
fi

DEST="$RUTA/$NOMBRE"

if [ -d "$DEST" ] && [ -n "$(ls -A "$DEST" 2>/dev/null)" ]; then
  echo "Error: '$DEST' ya existe y no está vacía." >&2
  exit 1
fi

if [ -z "$ORG" ]; then
  read -r -p "Org para el applicationId de Android [ar.knopoff]: " ORG || true
  ORG="${ORG:-ar.knopoff}"
fi

NOMBRE_DART="${NOMBRE//-/_}"

echo "Creando $DEST ..."
mkdir -p "$DEST"
cp -a "$PLANTILLA_DIR/." "$DEST/"
rm -f "$DEST/LEEME.md"

if [ "$OS" = "windows" ]; then
  find "$DEST" -type f \( -name "*.sh" -o -name "Dockerfile" -o -name "*.json" -o -name "*.md" \) \
    -exec sed -i 's/\r$//' {} +
fi

sed -i "s/NOMBRE DEL JUEGO/$NOMBRE/" "$DEST/CLAUDE.md"

cat > "$DEST/.devcontainer/proyecto.env" <<EOF
NOMBRE=$NOMBRE
NOMBRE_DART=$NOMBRE_DART
ORG=$ORG
EOF

mkdir -p "$DEST/docs"
cat > "$DEST/docs/diseno.md" <<EOF
# Diseño de $NOMBRE

(completar)
EOF
cat > "$DEST/docs/codigo.md" <<EOF
# Código de $NOMBRE

## Versiones de la partida

(completar: cada versión de GameSave y cómo se convierte la anterior)
EOF

CANON_URL="$(git -C "$CANON_DIR" remote get-url origin 2>/dev/null || true)"
if [ -z "$CANON_URL" ]; then
  CANON_URL="https://github.com/Ivanknop/gramonia-canon"
fi
CANON_URL="${CANON_URL%.git}"
case "$CANON_URL" in
  git@github.com:*)
    CANON_URL="https://github.com/${CANON_URL#git@github.com:}"
    ;;
esac

(
  cd "$DEST"
  git init -b main
  if [ "$OS" = "windows" ]; then
    git config core.autocrlf false
  fi
  git submodule add "$CANON_URL" canon
)

if [ "$OS" = "windows" ]; then
  mkdir -p "$DEST/.vscode"
  cat > "$DEST/.vscode/settings.json" <<'EOF'
{
  "files.eol": "\n"
}
EOF
fi

if [ "$OS" = "linux" ]; then
  chmod +x "$DEST/.devcontainer/post-create.sh"
  (cd "$DEST" && bash canon/tool/enlazar-skills.sh)
fi

GIT_NAME="$(git -C "$DEST" config user.name || true)"
GIT_EMAIL="$(git -C "$DEST" config user.email || true)"
COMMITEADO=0
if [ -n "$GIT_NAME" ] && [ -n "$GIT_EMAIL" ]; then
  (cd "$DEST" && git add -A && git commit -q -m "Juego nuevo desde gramonia-canon")
  COMMITEADO=1
fi

echo
echo "Listo: $DEST"
echo
echo "OJO: el applicationId de Android ($ORG.$NOMBRE_DART) no se puede cambiar después de publicar la app."
echo
echo "docs/ es local: docs/diseno.md queda solo en esta compu (hacele copia)."
echo "A git van solo docs/codigo.md, docs/release-*.md y docs/glosario-*.md."

if [ "$COMMITEADO" -eq 0 ]; then
  echo
  echo "Git no tiene user.name / user.email configurados: los archivos quedaron sin commitear."
  echo "Configuralo (git config --global user.name / user.email) y commiteá a mano."
fi

echo
echo "Próximos pasos:"
if [ "$OS" = "linux" ]; then
  echo '- Instalá Docker si no lo tenés, y agregá tu usuario al grupo docker'
  echo '  (sudo usermod -aG docker $USER; después cerrá sesión y volvé a entrar).'
  echo '- Instalá la extensión "Dev Containers" en VS Code.'
  echo "- Abrí $DEST en VS Code y elegí \"Reopen in Container\" (F1 -> Dev Containers: Reopen in Container)."
else
  echo '- Instalá Docker Desktop con el backend de WSL 2, y la extensión "Dev Containers" en VS Code.'
  echo '- Te conviene crear el proyecto dentro del sistema de archivos de WSL, no en una carpeta de Windows'
  echo '  (tipo C:\...): ahí el contenedor anda mucho más lento.'
  case "$RUTA" in
    [A-Za-z]:\\*|[A-Za-z]:/*)
      echo "- La ruta que pasaste ($RUTA) es de Windows: considerá crear el proyecto dentro de WSL en cambio."
      ;;
  esac
  echo "- Abrí la carpeta en VS Code y elegí \"Reopen in Container\" (F1 -> Dev Containers: Reopen in Container)."
  echo '- El celular por depuración inalámbrica (adb connect) funciona igual desde el contenedor.'
fi
