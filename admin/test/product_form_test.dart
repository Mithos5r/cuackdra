import 'package:cuackdra_admin/src/widgets/product_form.dart';
import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ProductFormScreen muestra los campos de edición', (
    tester,
  ) async {
    final client = cuackdra.Client('http://localhost:8080');
    await tester.pumpWidget(
      MaterialApp(home: ProductFormScreen(client: client)),
    );

    expect(find.text('Nuevo pato'), findsOneWidget);
    expect(find.text('Nombre *'), findsOneWidget);
    expect(find.text('Serie *'), findsOneWidget);
    expect(find.text('Precio (€) *'), findsOneWidget);
    expect(find.text('Publicado'), findsOneWidget);
    expect(find.text('Guardar'), findsOneWidget);
  });

  testWidgets('ProductFormScreen valida campos obligatorios', (tester) async {
    final client = cuackdra.Client('http://localhost:8080');
    await tester.pumpWidget(
      MaterialApp(home: ProductFormScreen(client: client)),
    );

    await tester.ensureVisible(find.text('Guardar'));
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();

    // Nombre, Serie y Precio + la etiqueta y el valor de la especificación y el
    // cuidado, que también son obligatorios.
    expect(find.text('Obligatorio'), findsNWidgets(6));
  });

  testWidgets('borrar una fila intermedia no arrastra el texto de otra fila', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final client = cuackdra.Client('http://localhost:8080');
    await tester.pumpWidget(
      MaterialApp(home: ProductFormScreen(client: client)),
    );

    Future<void> addSpec() async {
      await tester.ensureVisible(find.text('Añadir especificación'));
      await tester.tap(find.text('Añadir especificación'));
      await tester.pump();
    }

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Etiqueta 1'),
      'Material',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Valor 1'),
      'Goma',
    );

    await addSpec();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Etiqueta 2'),
      'Altura',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Valor 2'),
      '8 cm',
    );

    await addSpec();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Etiqueta 3'),
      'Peso',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Valor 3'),
      '90 g',
    );

    // Elimina la fila intermedia (Altura).
    await tester.tap(find.byTooltip('Eliminar especificación').at(1));
    await tester.pump();

    expect(find.text('Material'), findsOneWidget);
    expect(find.text('Goma'), findsOneWidget);
    expect(find.text('Peso'), findsOneWidget);
    expect(find.text('90 g'), findsOneWidget);
    expect(find.text('Altura'), findsNothing);
    expect(find.text('8 cm'), findsNothing);
    // La antigua fila 3 ahora ocupa la posición 2 con su propio contenido.
    expect(
      tester
          .widget<TextFormField>(
            find.widgetWithText(TextFormField, 'Etiqueta 2'),
          )
          .controller!
          .text,
      'Peso',
    );
  });

  testWidgets('borrar un cuidado intermedio conserva los demás', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final client = cuackdra.Client('http://localhost:8080');
    await tester.pumpWidget(
      MaterialApp(home: ProductFormScreen(client: client)),
    );

    Future<void> addTip() async {
      await tester.ensureVisible(find.text('Añadir cuidado'));
      await tester.tap(find.text('Añadir cuidado'));
      await tester.pump();
    }

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Cuidado 1'),
      'Lavar con agua tibia',
    );
    await addTip();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Cuidado 2'),
      'No usar disolventes',
    );
    await addTip();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Cuidado 3'),
      'Secar al aire',
    );

    await tester.tap(find.byTooltip('Eliminar cuidado').at(1));
    await tester.pump();

    expect(find.text('Lavar con agua tibia'), findsOneWidget);
    expect(find.text('Secar al aire'), findsOneWidget);
    expect(find.text('No usar disolventes'), findsNothing);
    expect(
      tester
          .widget<TextFormField>(find.widgetWithText(TextFormField, 'Cuidado 2'))
          .controller!
          .text,
      'Secar al aire',
    );
  });
}
