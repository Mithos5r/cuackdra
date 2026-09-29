import 'package:cuackdra_admin/src/util/assets.dart';
import 'package:cuackdra_admin/src/util/formatters.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  group('formatCents', () {
    test('convierte centimos a euros', () {
      expect(formatCents(1499), contains('14,99'));
      expect(formatCents(100), contains('1,00'));
      expect(formatCents(0), contains('0,00'));
    });
  });

  group('precio editable', () {
    test('formatCentsForInput quita moneda y separador de miles', () {
      expect(formatCentsForInput(1499), '14,99');
      expect(formatCentsForInput(0), '0,00');
      expect(formatCentsForInput(123456), '1234,56');
      expect(formatCentsForInput(123456), isNot(contains('€')));
    });

    test('parseEuroToCents acepta coma, punto, espacios y símbolo', () {
      expect(parseEuroToCents('14,99'), 1499);
      expect(parseEuroToCents('14.99'), 1499);
      expect(parseEuroToCents('14,99 €'), 1499);
      expect(parseEuroToCents('14,99\u00A0€'), 1499);
      expect(parseEuroToCents('1.234,56'), 123456);
      expect(parseEuroToCents('1234.56'), 123456);
      expect(parseEuroToCents('0,00'), 0);
    });

    test('parseEuroToCents rechaza lo que no es un número', () {
      expect(parseEuroToCents(''), isNull);
      expect(parseEuroToCents('   '), isNull);
      expect(parseEuroToCents('abc'), isNull);
      expect(parseEuroToCents('NaN'), isNull);
    });

    test('round-trip: formatCentsForInput -> parseEuroToCents', () {
      for (final cents in [1, 99, 100, 1499, 99999, 123456, 299990]) {
        expect(parseEuroToCents(formatCentsForInput(cents)), cents);
      }
    });
  });

  group('orderStatusLabel', () {
    test('etiquetas humanas', () {
      expect(orderStatusLabelFromName('preparing'), 'Preparando');
      expect(orderStatusLabelFromName('in_transit'), 'En camino');
      expect(orderStatusLabelFromName('delivered'), 'Entregado');
      expect(orderStatusLabelFromName('cancelled'), 'Cancelado');
    });
  });

  group('formatDateTime', () {
    test('formatea en es_ES con símbolos inicializados', () async {
      await initializeDateFormatting('es_ES');
      final formatted = formatDateTime(DateTime(2026, 9, 22, 15, 23));
      expect(formatted, '22/09/2026 15:23');
    });
  });

  group('resolveServerAsset', () {
    const host = 'http://localhost:8080/';

    test('resuelve rutas relativas contra el host del server', () {
      expect(
        resolveServerAsset('images/abc.png', host),
        'http://localhost:8080/images/abc.png',
      );
      expect(
        resolveServerAsset('/images/abc.png', host),
        'http://localhost:8080/images/abc.png',
      );
    });

    test('deja intactas las URLs absolutas', () {
      expect(
        resolveServerAsset('https://picsum.photos/seed/x/400/300', host),
        'https://picsum.photos/seed/x/400/300',
      );
      expect(
        resolveServerAsset('http://cdn.example.com/a.png', host),
        'http://cdn.example.com/a.png',
      );
      expect(
        resolveServerAsset('//cdn.example.com/a.png', host),
        '//cdn.example.com/a.png',
      );
      expect(
        resolveServerAsset('data:image/png;base64,AAAA', host),
        'data:image/png;base64,AAAA',
      );
    });

    test('devuelve el valor tal cual si no se puede resolver', () {
      expect(resolveServerAsset('', host), '');
      expect(resolveServerAsset('images/a.png', ''), 'images/a.png');
      expect(resolveServerAsset('images/a.png', 'not a url'),
          'images/a.png');
    });
  });

  group('validateImageUpload', () {
    test('acepta los formatos del allowlist del server', () {
      for (final name in ['a.jpg', 'a.JPEG', 'a.png', 'a.webp', 'a.gif']) {
        expect(validateImageUpload(fileName: name, byteLength: 2048), isNull);
      }
    });

    test('rechaza formato vacío, extensión inválida y tamaño', () {
      expect(validateImageUpload(fileName: 'a.txt', byteLength: 10), isNotNull);
      expect(validateImageUpload(fileName: 'noext', byteLength: 10), isNotNull);
      expect(validateImageUpload(fileName: 'a.png', byteLength: 0), isNotNull);
      expect(
        validateImageUpload(
          fileName: 'a.png',
          byteLength: kMaxImageUploadBytes + 1,
        ),
        isNotNull,
      );
      expect(
        validateImageUpload(fileName: 'a.png', byteLength: kMaxImageUploadBytes),
        isNull,
      );
    });

    test('imageExtensionOf normaliza a minúsculas sin punto', () {
      expect(imageExtensionOf('Foto.PNG'), 'png');
      expect(imageExtensionOf('a.tar.gz'), 'gz');
      expect(imageExtensionOf('sin'), '');
    });
  });

  group('tope de subida binaria', () {
    // El cuerpo de la petición lleva el ByteData como base64 dentro de un
    // `decode('…', 'base64')`, y Serverpod aplica maxRequestSize sobre ese
    // cuerpo, no sobre los bytes. Si el tope binario no deja margen para el
    // inflado, el límite es inalcanzable y el usuario recibe un 413.
    test('el tope binario cabe en el cuerpo con el factor de inflado', () {
      expect(
        kMaxBinaryUploadBytes * kRequestBodyInflation,
        lessThan(kServerMaxRequestBytes),
      );
    });

    test('el tamaño que se habría permitido antes ya no cabe', () {
      // 8 MB * 1.37 = 10.96 MB > 10.49 MB: era el bug corregido.
      expect(8 * 1024 * 1024 * kRequestBodyInflation,
          greaterThan(kServerMaxRequestBytes));
      expect(kMaxImageUploadBytes, lessThan(8 * 1024 * 1024));
    });

    test('el mensaje de error ya no miente sobre el máximo', () {
      final message = validateImageUpload(
        fileName: 'a.png',
        byteLength: kMaxImageUploadBytes + 1,
      );
      expect(message, contains('7 MB'));
    });
  });
}