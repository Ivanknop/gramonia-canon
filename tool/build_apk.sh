#!/usr/bin/env bash
# Arma el APK en apk/ con el nombre del juego. Desde la raíz del juego:
#   bash canon/tool/build_apk.sh debug|release [nombre]
# El nombre sale del "name:" de pubspec.yaml ("_" pasa a "-"); el segundo
# argumento lo reemplaza (por ejemplo gramonia-steps, que se llama "rpg").
# El release va siempre con --split-per-abi (le suma 2000 al código de versión
# del de 64 bits) y sin x86_64. Ver "Stack común" en canon/juegos.md.
set -euo pipefail

if [[ ! -f pubspec.yaml ]]; then
  echo 'No hay pubspec.yaml acá. Correlo desde la raíz del juego.' >&2
  exit 1
fi

mode="${1:-}"
game="${2:-$(sed -n 's/^name: *\([^ #]*\).*/\1/p' pubspec.yaml)}"
if [[ -z "$game" ]]; then
  echo 'No encontré "name:" en pubspec.yaml. Pasá el nombre como segundo argumento.' >&2
  exit 1
fi
name="app-${game//_/-}"
out='apk'
flutter_out='build/app/outputs/flutter-apk'

case "$mode" in
  debug)
    flutter build apk --debug
    mkdir -p "$out"
    mv "$flutter_out/app-debug.apk" "$out/$name-debug.apk"
    ;;
  release)
    version="$(sed -n 's/^version: *\([^+]*\).*/\1/p' pubspec.yaml)"
    flutter build apk --release --split-per-abi \
      --target-platform android-arm,android-arm64
    mkdir -p "$out"
    mv "$flutter_out/app-arm64-v8a-release.apk" "$out/$name-$version-release.apk"
    mv "$flutter_out/app-armeabi-v7a-release.apk" "$out/$name-$version-release-32bits.apk"
    ;;
  *)
    echo 'Uso: bash canon/tool/build_apk.sh debug|release [nombre]' >&2
    exit 1
    ;;
esac

# Las copias que deja Flutter (y los APK viejos) no hacen falta.
rm -f "$flutter_out"/*.apk "$flutter_out"/*.sha1
rm -rf build/app/outputs/apk
ls -lh "$out"
