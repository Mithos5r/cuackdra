import 'dart:io';
import 'dart:typed_data';

import 'package:cuackdra_admin/src/converters/glb_to_fsceneb.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('convierte el pato del repo y produce un .fsceneb', () async {
    final glb = File('../assets/models/flutter_duck.glb').readAsBytesSync();

    final result = await convertGlbToFsceneb(glb);

    // ignore: avoid_print
    print('origen:  ${result.sourceSizeLabel}');
    // ignore: avoid_print
    print('salida:  ${result.sizeLabel}');
    // ignore: avoid_print
    print('avisos:  ${result.warnings}');
    expect(result.byteLength, greaterThan(0));
  });

  test('rechaza un archivo que no es .glb', () {
    expect(
      () => convertGlbToFsceneb(Uint8List.fromList(List.filled(64, 7))),
      throwsA(isA<ModelConversionException>()),
    );
  });

  test('rechaza un archivo vacío', () {
    expect(
      () => convertGlbToFsceneb(Uint8List(0)),
      throwsA(isA<ModelConversionException>()),
    );
  });

  test('avisa cuando el convertido no cabe, diciendo los dos tamaños', () async {
    // Medido sobre assets/models/flutter_duck.glb: 4.83 MB -> 8.59 MB, así que
    // un modelo de ejemplo del repo no entra en los 4 MB. La conversión agranda
    // el archivo y el admin tiene que explicarlo en vez de dejar que el
    // servidor rechace la subida.
    final result = await convertGlbToFsceneb(
      File('../assets/models/flutter_duck.glb').readAsBytesSync(),
    );

    expect(result.exceedsLimit, isTrue);
    final reason = result.overLimitReason!;
    expect(reason, contains(result.sourceSizeLabel));
    expect(reason, contains(result.sizeLabel));
    expect(reason, contains('4.0 MB'));
  });

  test('un modelo dentro del límite no da motivo de rechazo', () {
    final fits = ConvertedModel(
      bytes: Uint8List(16),
      sourceBytes: 1024,
      warnings: const [],
    );
    expect(fits.exceedsLimit, isFalse);
    expect(fits.overLimitReason, isNull);
  });
}
