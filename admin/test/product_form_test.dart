import 'package:cuackdra_admin/src/widgets/product_form.dart';
import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ProductFormScreen muestra los campos de edición', (tester) async {
    final client = cuackdra.Client('http://localhost:8080');
    await tester.pumpWidget(
      MaterialApp(
        home: ProductFormScreen(client: client),
      ),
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
      MaterialApp(
        home: ProductFormScreen(client: client),
      ),
    );

    await tester.ensureVisible(find.text('Guardar'));
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();

    expect(find.text('Obligatorio'), findsNWidgets(3));
  });
}