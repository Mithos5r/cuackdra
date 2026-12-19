import 'dart:io';
import 'dart:typed_data';

import 'package:cuackdra_admin/src/converters/glb_convert_pure.dart';
import 'package:flutter_test/flutter_test.dart';

/// Lo que ejecuta el Web Worker (`glb_worker_entry.dart`): el núcleo puro, sin
/// pasar por `compute` ni por el import condicional. Si algo falla aquí, falla
/// también la conversión en el navegador.
void main() {
  test('convierte el pato con el núcleo puro', () {
    final glb = File('../assets/models/flutter_duck.glb').readAsBytesSync();

    final result = convertGlbPure(glb);

    expect(result.bytes, isNotEmpty);
    expect(result.bytes.sublist(0, 4), 'FSCB'.codeUnits);
    expect(result.warnings, isEmpty);
  });

  test('valida antes de importar, con los errores que ve el admin', () {
    expect(
      () => validateGlbBytes(Uint8List(0)),
      throwsA(isA<ModelConversionException>()),
    );
    expect(
      () => validateGlbBytes(Uint8List.fromList(List.filled(64, 7))),
      throwsA(isA<ModelConversionException>()),
    );
    expect(
      () => validateGlbBytes(Uint8List.fromList('glTF'.codeUnits)),
      throwsA(isA<ModelConversionException>()),
    );
  });

  test('acepta la cabecera glTF con versión 2', () {
    final header = Uint8List(12);
    header.setAll(0, 'glTF'.codeUnits);
    header[4] = 2;

    expect(looksLikeGlb(header), isTrue);
    expect(() => validateGlbBytes(header), returnsNormally);
  });
}
