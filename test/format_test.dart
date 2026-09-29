import 'package:flutter_test/flutter_test.dart';

import 'package:cuackdra_ecommerce/core/utils/format.dart';
import 'package:cuackdra_ecommerce/core/utils/server_asset.dart';

void main() {
  const nbsp = '\u00A0';

  group('Formatos de precio en euros', () {
    test('formatCents formatea céntimos en es_ES', () {
      expect(formatCents(1499), '14,99$nbsp€');
      expect(formatCents(0), '0,00$nbsp€');
      expect(formatCents(123456), '1.234,56$nbsp€');
      expect(formatCents(29990), '299,90$nbsp€');
    });

    test('formatPrice formatea valores decimales en es_ES', () {
      expect(formatPrice(15.2), '15,20$nbsp€');
      expect(formatPrice(0), '0,00$nbsp€');
      expect(formatPrice(1234.5), '1.234,50$nbsp€');
    });
  });

  group('resolveServerAsset', () {
    const host = 'http://localhost:8080/';

    test('resuelve rutas relativas de imágenes contra el server', () {
      expect(
        resolveServerAsset('images/abc.png', host),
        'http://localhost:8080/images/abc.png',
      );
      expect(
        resolveServerAsset('/images/abc.png', host),
        'http://localhost:8080/images/abc.png',
      );
    });

    test('deja intactas las URLs absolutas del catálogo de seed', () {
      const seed = 'https://picsum.photos/seed/duck/600/600';
      expect(resolveServerAsset(seed, host), seed);
      expect(resolveServerAsset('//cdn.example.com/a.png', host),
          '//cdn.example.com/a.png');
    });

    test('devuelve el valor tal cual si no se puede resolver', () {
      expect(resolveServerAsset('', host), '');
      expect(resolveServerAsset('images/a.png', ''), 'images/a.png');
    });

    test('resuelve la ruta de un modelo 3D servido', () {
      // El servidor devuelve /models/<uuid>.fsceneb. Si esto no se resolviera,
      // el UrlSceneLoader pediría una ruta relativa y fallaría al cargar.
      expect(
        resolveServerAsset('/models/8a1b0c2d.fsceneb', host),
        'http://localhost:8080/models/8a1b0c2d.fsceneb',
      );
      // Y con un CDN delante, la URL absoluta se respeta.
      const cdn = 'https://cdn.example.com/models/8a1b0c2d.fsceneb';
      expect(resolveServerAsset(cdn, host), cdn);
    });
  });
}