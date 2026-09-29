import 'dart:typed_data';

import 'package:cuackdra_server/src/catalog/model_storage.dart';
import 'package:test/test.dart';

void main() {
  group('hasFscenebMagicBytes', () {
    test('accepts the header emitted by flutter_scene 0.23.0', () {
      // 'FSCB' + version 2 as uint32 little-endian, read off a real file.
      final header = Uint8List.fromList([
        0x46, 0x53, 0x43, 0x42, 0x02, 0x00, 0x00, 0x00, //
        0x18, 0x85, 0x89, 0x00, 0x00, 0x00, 0x00, 0x00,
      ]);
      expect(hasFscenebMagicBytes(header), isTrue);
    });

    test('accepts a bare 8-byte header with no payload', () {
      expect(
        hasFscenebMagicBytes(
          Uint8List.fromList([0x46, 0x53, 0x43, 0x42, 0x02, 0x00, 0x00, 0x00]),
        ),
        isTrue,
      );
    });

    test('rejects a .glb', () {
      expect(
        hasFscenebMagicBytes(
          Uint8List.fromList([0x67, 0x6C, 0x54, 0x46, 0x02, 0x00, 0x00, 0x00]),
        ),
        isFalse,
      );
    });

    test('rejects another version', () {
      expect(
        hasFscenebMagicBytes(
          Uint8List.fromList([0x46, 0x53, 0x43, 0x42, 0x03, 0x00, 0x00, 0x00]),
        ),
        isFalse,
      );
    });

    test('rejects short, empty and random payloads', () {
      expect(hasFscenebMagicBytes(Uint8List(0)), isFalse);
      expect(hasFscenebMagicBytes(Uint8List(4)), isFalse);
      expect(
        hasFscenebMagicBytes(Uint8List.fromList([0x46, 0x53, 0x43])),
        isFalse,
      );
      expect(
        hasFscenebMagicBytes(
          Uint8List.fromList(List<int>.generate(64, (i) => i)),
        ),
        isFalse,
      );
    });
  });

  group('tope de modelo', () {
    test('cabe en el cuerpo de la petición con el factor de inflado', () {
      // El ByteData viaja como decode('<base64>', 'base64'): 4 MB -> 5.5 MB de
      // cuerpo, dentro de los 10 MB de maxRequestSize.
      expect(kMaxModelUploadBytes * 1.37, lessThan(10 * 1024 * 1024));
    });
  });
}
