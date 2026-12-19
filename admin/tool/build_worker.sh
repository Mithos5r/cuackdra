#!/bin/sh
# Compila el Web Worker que convierte .glb -> .fsceneb fuera del hilo principal
# (admin/lib/src/converters/glb_worker_entry.dart) a web/glb_worker.dart.js,
# que es el binario que glb_worker_client.dart abre con `Worker`.
#
# El JS se versionea a propósito: así `flutter run -d chrome` y
# `flutter build web` no necesitan pasos extra, y el admin nunca se queda sin
# worker por olvidar regenerarlo. Hay que volver a ejecutar este script cuando
# cambie la conversión (glb_convert_pure.dart / glb_worker_entry.dart) o cuando
# se actualice flutter_scene, que está pineado en pubspec.yaml.
#
# Uso: desde admin/, `sh tool/build_worker.sh`
set -e
cd "$(dirname "$0")/.."

dart compile js -O2 --no-source-maps \
  -o web/glb_worker.dart.js \
  lib/src/converters/glb_worker_entry.dart

# Lista de fuentes del compilador: ruido para el repo.
rm -f web/glb_worker.dart.js.deps

echo "OK: web/glb_worker.dart.js ($(wc -c < web/glb_worker.dart.js) bytes)"
