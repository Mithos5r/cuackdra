# cuackdra_admin

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Worker de conversión 3D

La conversión `.glb` → `.fsceneb` (`lib/src/converters/`) corre en un Web Worker
para no congelar la vista mientras dura: `glb_to_fsceneb.dart` orquesta,
`glb_convert_pure.dart` es el núcleo compartido y `glb_worker_client.dart` habla
con el worker.

El binario `web/glb_worker.dart.js` está versionado a propósito, así que no hay
que hacer nada extra para `flutter run -d chrome` ni para `flutter build web`.
Hay que regenerarlo solo cuando cambie la conversión o se actualice
`flutter_scene` (pineado en `pubspec.yaml`):

```sh
sh tool/build_worker.sh   # desde admin/
```

Si el binario falta o no carga, el admin cae a la conversión en el hilo
principal: la conversión funciona, pero la vista se bloquea durante ella.
