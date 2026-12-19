import 'dart:typed_data';

import 'package:cuackdra_admin/src/converters/glb_to_fsceneb.dart';
import 'package:cuackdra_admin/src/widgets/model_preview_dialog.dart';
import 'package:cuackdra_admin/src/widgets/model_upload_field.dart';
import 'package:cuackdra_admin/src/widgets/product_form.dart';
import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:cuackdra_viewer/cuackdra_viewer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

/// El formulario es un `SingleChildScrollView` y la sección del modelo cae por
/// debajo del pliegue. Con una ventana alta se evita pelearse con el scroll en
/// tests que solo comprueban que algo está en el árbol.
void useTallWindow(WidgetTester tester) {
  tester.view.physicalSize = const Size(1200, 3000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

cuackdra.Product productWithModel() => cuackdra.Product(
  id: 7,
  name: 'Pato de la Laguna Oscura',
  descriptionShort: 'corto',
  descriptionFull: 'largo',
  series: 'Origen',
  priceCents: 1200,
  ratingScore: 4.5,
  reviewCount: 3,
  cuackPoints: 5,
  imageUrl: '/images/pato.png',
  gallery: const [],
  badges: const [],
  published: true,
  modelUrl: '/models/8a1b0c2d.fsceneb',
  modelBytes: 1024,
);

void main() {
  testWidgets('un pato nuevo avisa de que hay que guardarlo antes de subir', (
    tester,
  ) async {
    useTallWindow(tester);
    final client = cuackdra.Client('http://localhost:8080');
    await tester.pumpWidget(
      MaterialApp(home: ProductFormScreen(client: client)),
    );

    expect(
      find.textContaining('Guarda el pato una vez para poder subirle'),
      findsOneWidget,
    );
    // Sin id no hay nada contra lo que subir, así que el campo ni se monta.
    expect(find.byType(ModelUploadField), findsNothing);
    expect(find.text('Subir modelo'), findsNothing);
  });

  testWidgets('un pato con modelo muestra lo que hay en el servidor', (
    tester,
  ) async {
    useTallWindow(tester);
    final client = cuackdra.Client('http://localhost:8080');
    await tester.pumpWidget(
      MaterialApp(
        home: ProductFormScreen(client: client, product: productWithModel()),
      ),
    );

    expect(find.text('En el servidor: 1 KB'), findsOneWidget);
    expect(find.text('Ver el servido'), findsOneWidget);
    expect(find.text('Quitar del servidor'), findsOneWidget);
    expect(find.text('Elegir archivo .glb'), findsOneWidget);
  });

  testWidgets('un modelo sin modelBytes no muestra un tamaño inventado', (
    tester,
  ) async {
    useTallWindow(tester);
    final client = cuackdra.Client('http://localhost:8080');
    final product = productWithModel();
    await tester.pumpWidget(
      MaterialApp(
        home: ProductFormScreen(
          client: client,
          product: product.copyWith(modelBytes: null),
        ),
      ),
    );

    expect(find.text('Ver el servido'), findsOneWidget);
    expect(find.text('En el servidor'), findsOneWidget);
    // Un pato subido antes de que existiera modelBytes no puede fingir que
    // pesa 0 B: se omite el tamaño.
    expect(find.textContaining('0 B'), findsNothing);
  });

  group('modelPreviewLoader', () {
    test('con URL carga desde el servidor, que es lo que verá el usuario', () {
      final loader = modelPreviewLoader(
        servedUrl: 'http://localhost:8080/models/8a1b0c2d.fsceneb',
      );
      expect(loader, isA<UrlSceneLoader>());
      expect(
        (loader as UrlSceneLoader).url,
        'http://localhost:8080/models/8a1b0c2d.fsceneb',
      );
    });

    test('sin URL carga los bytes locales, sin red', () {
      final model = ConvertedModel(
        bytes: Uint8List.fromList([0x46, 0x53, 0x43, 0x42]),
        sourceBytes: 2048,
        warnings: const [],
      );
      expect(modelPreviewLoader(model: model), isA<BytesSceneLoader>());
    });

    test('la URL gana al modelo local aunque venir ambos', () {
      final model = ConvertedModel(
        bytes: Uint8List.fromList([0x46, 0x53, 0x43, 0x42]),
        sourceBytes: 2048,
        warnings: const [],
      );
      expect(
        modelPreviewLoader(model: model, servedUrl: 'https://x.test/m.fsceneb'),
        isA<UrlSceneLoader>(),
      );
    });
  });
}
