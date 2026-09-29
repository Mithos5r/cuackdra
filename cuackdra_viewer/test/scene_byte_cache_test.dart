import 'dart:typed_data';

import 'package:cuackdra_viewer/cuackdra_viewer.dart';
import 'package:flutter_test/flutter_test.dart';

Uint8List bytesOf(int length, {int fill = 1}) =>
    Uint8List.fromList(List<int>.filled(length, fill));

void main() {
  group('SceneByteCache', () {
    test('guarda y devuelve los bytes de una URL', () {
      final cache = SceneByteCache(maxBytes: 1000);
      final bytes = bytesOf(10, fill: 7);

      expect(cache.put('/m.fsceneb', bytes), isNull);
      expect(cache.peek('/m.fsceneb'), same(bytes));
      expect(cache.length, 1);
      expect(cache.usedBytes, 10);
    });

    test('una URL ausente devuelve null y no mete nada', () {
      final cache = SceneByteCache();
      expect(cache.peek('/no.fsceneb'), isNull);
      expect(cache.length, 0);
      expect(cache.usedBytes, 0);
    });

    test('una URL no puede cambiar de contenido', () {
      final cache = SceneByteCache();
      final first = bytesOf(4, fill: 1);
      cache.put('/m.fsceneb', first);

      // El servidor sirve modelos inmutables, así que una segunda respuesta
      // distinta para la misma URL no se acepta: se devuelve la cacheada.
      final returned = cache.put('/m.fsceneb', bytesOf(4, fill: 9));

      expect(returned, same(first));
      expect(cache.peek('/m.fsceneb'), same(first));
      expect(
        cache.usedBytes,
        4,
        reason: 'no debe contar los bytes descartados',
      );
    });

    test(
      'un modelo mayor que el tope no se cachea pero la carga sigue',
      () async {
        final cache = SceneByteCache(maxBytes: 10);
        final big = bytesOf(11);

        expect(cache.put('/grande.fsceneb', big), isNull);
        expect(cache.length, 0);
        expect(cache.usedBytes, 0);

        // El caso real: `load` no falla, solo descarga de nuevo la próxima vez.
        final got = await cache.bytesFor('/grande.fsceneb', () async => big);
        expect(got, same(big));
        expect(cache.length, 0, reason: 'no debe retenerse lo que no cabe');
      },
    );

    test('bytesFor no vuelve a descargar lo que ya tiene', () async {
      final cache = SceneByteCache();
      var calls = 0;
      Future<Uint8List> fetch() async {
        calls++;
        return bytesOf(8);
      }

      await cache.bytesFor('/a.fsceneb', fetch);
      await cache.bytesFor('/a.fsceneb', fetch);
      await cache.bytesFor('/a.fsceneb', fetch);

      expect(calls, 1);
    });

    test('dos cargas simultáneas comparten una sola descarga', () async {
      final cache = SceneByteCache();
      var calls = 0;
      final bytes = bytesOf(8);
      Future<Uint8List> slowFetch() async {
        calls++;
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return bytes;
      }

      final both = await Future.wait([
        cache.bytesFor('/a.fsceneb', slowFetch),
        cache.bytesFor('/a.fsceneb', slowFetch),
      ]);

      expect(calls, 1);
      expect(both[0], same(bytes));
      expect(both[1], same(bytes));
      expect(cache.pendingDownloads, 0);
    });

    test(
      'una descarga fallida no se cachea ni envenena las siguientes',
      () async {
        final cache = SceneByteCache();
        var calls = 0;
        final good = bytesOf(4, fill: 5);
        Future<Uint8List> failing() async {
          calls++;
          if (calls == 1) throw StateError('sin red');
          return good;
        }

        await expectLater(
          cache.bytesFor('/a.fsceneb', failing),
          throwsStateError,
        );
        expect(cache.length, 0);
        expect(cache.pendingDownloads, 0);

        // El siguiente intento es el primero de verdad, no un reintento de un
        // error ya cacheado.
        final got = await cache.bytesFor('/a.fsceneb', failing);
        expect(calls, 2);
        expect(got, same(good));
      },
    );

    test('expulsa la menos reciente cuando se pasa del tope', () {
      final cache = SceneByteCache(maxBytes: 25);
      cache.put('/a.fsceneb', bytesOf(10, fill: 1));
      cache.put('/b.fsceneb', bytesOf(10, fill: 2));
      cache.put('/c.fsceneb', bytesOf(10, fill: 3));

      // 30 pedidos de un tope de 25: /a es la menos reciente, se va.
      expect(cache.usedBytes, 20);
      expect(cache.peek('/a.fsceneb'), isNull);
      expect(cache.peek('/b.fsceneb'), isNotNull);
      expect(cache.peek('/c.fsceneb'), isNotNull);
    });

    test('usar una entrada la salva de la expulsión', () {
      final cache = SceneByteCache(maxBytes: 25);
      cache.put('/a.fsceneb', bytesOf(10, fill: 1));
      cache.put('/b.fsceneb', bytesOf(10, fill: 2));

      // Tocar /a la convierte en la más reciente, así que ahora la que se
      // expulsa es /b, no /a. Esto es lo que separa LRU de FIFO.
      cache.peek('/a.fsceneb');
      cache.put('/c.fsceneb', bytesOf(10, fill: 3));

      expect(cache.peek('/a.fsceneb'), isNotNull);
      expect(cache.peek('/b.fsceneb'), isNull);
      expect(cache.usedBytes, 20);
    });

    test('el tope nunca se pasa por mucho que se acumule', () {
      final cache = SceneByteCache(maxBytes: 100);
      for (var i = 0; i < 50; i++) {
        cache.put('/m$i.fsceneb', bytesOf(37, fill: i));
        expect(cache.usedBytes, lessThanOrEqualTo(100));
      }
      expect(cache.length, 2, reason: '100 / 37 = 2 modelos enteros');
      expect(cache.usedBytes, 74);
    });

    test('remove y clear devuelven los bytes a cero', () {
      final cache = SceneByteCache();
      cache.put('/a.fsceneb', bytesOf(10));
      cache.put('/b.fsceneb', bytesOf(20));
      expect(cache.usedBytes, 30);

      expect(cache.remove('/a.fsceneb'), isTrue);
      expect(cache.remove('/a.fsceneb'), isFalse);
      expect(cache.usedBytes, 20);

      cache.clear();
      expect(cache.usedBytes, 0);
      expect(cache.isEmpty, isTrue);
    });

    test('urls van de la menos reciente a la más reciente', () {
      final cache = SceneByteCache();
      cache.put('/a.fsceneb', bytesOf(1));
      cache.put('/b.fsceneb', bytesOf(1));
      cache.put('/c.fsceneb', bytesOf(1));

      expect(cache.urls, ['/a.fsceneb', '/b.fsceneb', '/c.fsceneb']);

      // Tocar /a lo manda al final, que es como la lista se convierte en el
      // orden de expulsión.
      cache.peek('/a.fsceneb');
      expect(cache.urls, ['/b.fsceneb', '/c.fsceneb', '/a.fsceneb']);
    });

    test('el tope por defecto aguanta varios modelos completos', () {
      // 4 MB es el máximo que acepta el servidor por modelo.
      const kMaxModel = 4 * 1024 * 1024;
      final cache = SceneByteCache();
      for (var i = 0; i < 16; i++) {
        cache.put('/m$i.fsceneb', bytesOf(kMaxModel, fill: i % 200 + 1));
      }
      expect(
        cache.length,
        SceneByteCache.kDefaultSceneByteCacheBytes ~/ kMaxModel,
      );
      expect(cache.usedBytes, lessThanOrEqualTo(32 * 1024 * 1024));
    });
  });
}
