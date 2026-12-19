// ignore_for_file: avoid_print

import 'dart:io';
import 'dart:typed_data';

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';

class _MemoryStorage implements KeyValueStorage {
  String? _value;

  @override
  Future<String?> get(String key) async => _value;

  @override
  Future<void> set(String key, String? value) async {
    _value = value;
  }
}

Uint32List _crcTable() {
  final table = Uint32List(256);
  for (var i = 0; i < 256; i++) {
    var c = i;
    for (var k = 0; k < 8; k++) {
      c = (c & 1) == 1 ? 0xEDB88320 ^ (c >> 1) : c >> 1;
    }
    table[i] = c;
  }
  return table;
}

int _crc32(Uint8List bytes, [int start = 0, int? end]) {
  final table = _crcTable();
  final limit = end ?? bytes.length;
  var c = 0xFFFFFFFF;
  for (var i = start; i < limit; i++) {
    c = table[(c ^ bytes[i]) & 0xFF] ^ (c >> 8);
  }
  return c ^ 0xFFFFFFFF;
}

BytesBuilder _chunk(String type, Uint8List data) {
  final builder = BytesBuilder();
  final length = ByteData(4)..setUint32(0, data.length);
  builder.add(length.buffer.asUint8List());
  final typeBytes = Uint8List.fromList(type.codeUnits);
  builder.add(typeBytes);
  builder.add(data);
  final crcInput = Uint8List(typeBytes.length + data.length)
    ..setRange(0, typeBytes.length, typeBytes)
    ..setRange(typeBytes.length, typeBytes.length + data.length, data);
  final crc = ByteData(4)..setUint32(0, _crc32(crcInput));
  builder.add(crc.buffer.asUint8List());
  return builder;
}

/// Builds a real, decodable RGB PNG of [width]x[height] pixels with noisy
/// pixels, so the compressed result stays well above the 150 KB that used to be
/// the effective upload limit (request body JSON + `List<int>` inflation).
Uint8List buildNoisyPng({int width = 900, int height = 900}) {
  final raw = Uint8List(height * (1 + width * 3));
  var offset = 0;
  var seed = 0x2F6E2B1;
  for (var y = 0; y < height; y++) {
    raw[offset++] = 0;
    for (var x = 0; x < width; x++) {
      seed = (seed * 1103515245 + 12345) & 0x7FFFFFFF;
      raw[offset++] = (seed >> 16) & 0xFF;
      seed = (seed * 1103515245 + 12345) & 0x7FFFFFFF;
      raw[offset++] = (seed >> 16) & 0xFF;
      seed = (seed * 1103515245 + 12345) & 0x7FFFFFFF;
      raw[offset++] = (seed >> 16) & 0xFF;
    }
  }

  final ihdr = ByteData(13)
    ..setUint32(0, width)
    ..setUint32(4, height)
    ..setUint8(8, 8)
    ..setUint8(9, 2)
    ..setUint8(10, 0)
    ..setUint8(11, 0)
    ..setUint8(12, 0);

  final png = BytesBuilder()
    ..add([137, 80, 78, 71, 13, 10, 26, 10])
    ..add(_chunk('IHDR', ihdr.buffer.asUint8List()).takeBytes())
    ..add(
      _chunk(
        'IDAT',
        Uint8List.fromList(ZLibEncoder(level: 1).convert(raw)),
      ).takeBytes(),
    )
    ..add(_chunk('IEND', Uint8List(0)).takeBytes());
  return png.takeBytes();
}

String _resolveAsset(String value, String baseUrl) {
  if (value.isEmpty) return value;
  if (value.startsWith('//')) return value;
  final uri = Uri.tryParse(value);
  if (uri != null && uri.hasScheme) return value;
  return Uri.parse(baseUrl).resolve(value).toString();
}

Future<void> main() async {
  const serverUrl = String.fromEnvironment(
    'SERVER_URL',
    defaultValue: 'http://localhost:8080',
  );
  const demoEmail = String.fromEnvironment('DEMO_EMAIL');
  const demoPassword = String.fromEnvironment('DEMO_PASSWORD');
  if (demoEmail.isEmpty || demoPassword.isEmpty) {
    stderr.writeln(
      'Define DEMO_EMAIL y DEMO_PASSWORD (--dart-define o dart run -D) '
      'con las credenciales admin del servidor.',
    );
    exitCode = 64;
    return;
  }
  final client = cuackdra.Client(serverUrl);
  final sessionManager = ClientAuthSessionManager(
    storage: KeyValueClientAuthSuccessStorage(
      keyValueStorage: _MemoryStorage(),
    ),
  );
  client.authSessionManager = sessionManager;
  try {
    final login = await client.cuackAuth.login(
      email: demoEmail,
      password: demoPassword,
    );
    await client.auth.updateSignedInUser(login);
    print('LOGIN OK (authUserId ${login.authUserId})');

    final categories = await client.staff.listCategories();
    print(
      'CATEGORIES OK: ${categories.length} (${categories.map((c) => c.name).toList()})',
    );

    final products = await client.staff.listProducts(
      page: 0,
      pageSize: 100,
      includeUnpublished: true,
    );
    print(
      'LIST PRODUCTS OK: ${products.totalCount} productos (incl. no publicados)',
    );

    final png = buildNoisyPng();
    print(
      'UPLOAD sending ${(png.length / 1024).toStringAsFixed(1)} KB png '
      '(${((png.length * 4 / 3) / 1024).toStringAsFixed(1)} KB base64)',
    );
    final stored = await client.staff.uploadProductImage(
      ByteData.sublistView(png),
      'png',
    );
    print('UPLOAD OK: $stored');

    final servedUrl = _resolveAsset(stored, client.host);
    final httpClient = HttpClient();
    try {
      final request = await httpClient.getUrl(Uri.parse(servedUrl));
      final response = await request.close();
      final body = await response.fold<int>(
        0,
        (sum, chunk) => sum + chunk.length,
      );
      print(
        'GET OK: $servedUrl -> ${response.statusCode} '
        '${response.headers.contentType?.mimeType}, $body bytes',
      );
      if (response.statusCode != 200) {
        throw StateError('La imagen servida devolvió ${response.statusCode}');
      }
      if (body != png.length) {
        throw StateError(
          'La imagen servida pesa $body bytes y la subida ${png.length}',
        );
      }
      final cors = response.headers.value('access-control-allow-origin');
      print('CORS OK: Access-Control-Allow-Origin: $cors');
      if (cors != '*') {
        throw StateError(
          'La imagen servida no envía Access-Control-Allow-Origin: $cors',
        );
      }
    } finally {
      httpClient.close(force: true);
    }

    final orders = await client.staff.listOrdersAdmin(page: 0, pageSize: 10);
    print('LIST ORDERS OK: ${orders.totalCount} pedidos');

    if (orders.items.isNotEmpty) {
      final orderId = orders.items.first.id;
      final detail = await client.staff.getOrderDetailAdmin(orderId);
      print(
        'ORDER DETAIL OK: ${detail?.order.label} (${detail?.items.length} items, '
        'first product: ${detail?.items.first.product?.name})',
      );
      await client.staff.setOrderStatus(
        orderId,
        cuackdra.OrderStatus.delivered,
      );
      final after = await client.staff.listOrdersAdmin(
        page: 0,
        pageSize: 10,
        status: cuackdra.OrderStatus.delivered,
      );
      print(
        'SET STATUS OK: pedido $orderId en delivered (${after.items.map((o) => o.id).contains(orderId)})',
      );

      final secondPage = await client.staff.listOrdersAdmin(
        page: 1,
        pageSize: 2,
      );
      print(
        'PAGINATION OK: page 1 size 2 -> ${secondPage.items.length} items, '
        'hasMore ${secondPage.hasMore}, total ${secondPage.totalCount}',
      );
    }
    print('SMOKE OK');
  } catch (e) {
    print('SMOKE FAILED: $e');
    rethrow;
  }
  client.close();
}
