import 'package:cuackdra_admin/src/screens/shelf_editor_screen.dart';
import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

/// Réplica del `Expanded(child: screens[_index])` de `ShellScreen`: un único
/// hueco cuyo hijo se cambia por índice.
///
/// El bug: las tres listas son del mismo `runtimeType` sin `key`, así que al
/// pasar de una a otra Flutter reutiliza el `State` ya montado. El título sí
/// cambia (sale de `widget.shelf`), pero el estado cargado no: la lista
/// curada, el error y el indicador de carga se quedan los de la lista anterior.
/// Con `key` por slug se monta un `State` nuevo y la carga se repite.
class _ShelfSwitcher extends StatefulWidget {
  const _ShelfSwitcher({required this.client, this.withKeys = true});

  final cuackdra.Client client;
  final bool withKeys;

  @override
  State<_ShelfSwitcher> createState() => _ShelfSwitcherState();
}

class _ShelfSwitcherState extends State<_ShelfSwitcher> {
  int _index = 0;

  void _next() =>
      setState(() => _index = (_index + 1) % CuratedShelf.values.length);

  @override
  Widget build(BuildContext context) {
    final screens = [
      for (final shelf in CuratedShelf.values)
        ShelfEditorScreen(
          key: widget.withKeys ? ValueKey('shelf-${shelf.slug}') : null,
          client: widget.client,
          shelf: shelf,
        ),
    ];
    return Scaffold(
      body: Row(children: [Expanded(child: screens[_index])]),
      floatingActionButton: FloatingActionButton(
        onPressed: _next,
        child: const Icon(Icons.swap_horiz),
      ),
    );
  }
}

void main() {
  // Puerto cerrado a propósito: lo que se comprueba es el encabezado y el ciclo
  // de carga de cada lista, no los datos.
  final client = cuackdra.Client('http://127.0.0.1:1');

  // El admin es una consola de escritorio: la superficie por defecto de las
  // pruebas (800x600) desborda la cabecera.
  Future<void> useDesktopSurface(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1600, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  /// Espera a que el cliente agote el reintento (timer de 20 s) para que la
  /// carga falle y el test no acabe con timers pendientes.
  Future<void> failRequests(WidgetTester tester) =>
      tester.pump(const Duration(seconds: 30));

  void expectLoading(WidgetTester tester) {
    expect(find.byType(CircularProgressIndicator), findsWidgets);
    expect(find.text('Sin datos'), findsNothing);
  }

  void expectFailed(WidgetTester tester) {
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Sin datos'), findsOneWidget);
  }

  testWidgets('al cambiar de lista el título y la carga se reinician', (
    tester,
  ) async {
    await useDesktopSurface(tester);
    await tester.pumpWidget(MaterialApp(home: _ShelfSwitcher(client: client)));

    expect(find.text('Novedades'), findsOneWidget);
    expectLoading(tester);

    await failRequests(tester);
    expectFailed(tester);

    await tester.tap(find.byIcon(Icons.swap_horiz));
    await tester.pump();

    // Título de la nueva lista...
    expect(find.text('Más vendidos'), findsOneWidget);
    expect(find.text('Novedades'), findsNothing);
    // ...y carga nueva: con el State reutilizado seguiría en error.
    expectLoading(tester);

    await failRequests(tester);
    expectFailed(tester);

    await tester.tap(find.byIcon(Icons.swap_horiz));
    await tester.pump();

    expect(find.text('Favoritos (Amor Patónico)'), findsOneWidget);
    expect(find.text('Más vendidos'), findsNothing);
    expectLoading(tester);

    await failRequests(tester);
    expectFailed(tester);
  });

  testWidgets('sin key la carga de la lista anterior se queda pegada', (
    tester,
  ) async {
    await useDesktopSurface(tester);
    await tester.pumpWidget(
      MaterialApp(home: _ShelfSwitcher(client: client, withKeys: false)),
    );

    await failRequests(tester);
    expectFailed(tester);

    await tester.tap(find.byIcon(Icons.swap_horiz));
    await tester.pump();

    // El título cambia, pero el State es el de novedades: no hay carga nueva.
    expect(find.text('Más vendidos'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Sin datos'), findsOneWidget);
  });

  testWidgets('el subtítulo de la lista también cambia', (tester) async {
    await useDesktopSurface(tester);
    await tester.pumpWidget(MaterialApp(home: _ShelfSwitcher(client: client)));

    expect(
      find.textContaining(
        'Sin curationado se muestran los 4 patos más recientes',
      ),
      findsOneWidget,
    );
    expect(
      find.textContaining('Se precarga con las unidades realmente vendidas'),
      findsNothing,
    );

    await tester.tap(find.byIcon(Icons.swap_horiz));
    await tester.pump();

    expect(
      find.textContaining('Se precarga con las unidades realmente vendidas'),
      findsOneWidget,
    );
    expect(
      find.textContaining(
        'Sin curationado se muestran los 4 patos más recientes',
      ),
      findsNothing,
    );
    await failRequests(tester);
  });

  testWidgets('el encabezado se ve cargando y cuando la carga falla', (
    tester,
  ) async {
    await useDesktopSurface(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ShelfEditorScreen(
            client: client,
            shelf: CuratedShelf.favoritos,
          ),
        ),
      ),
    );

    // Primer frame: todavía cargando, pero el título ya está.
    expect(find.text('Favoritos (Amor Patónico)'), findsOneWidget);
    expect(
      find.textContaining('Lista propia de la sección "Amor Patónico"'),
      findsOneWidget,
    );
    expectLoading(tester);

    await failRequests(tester);
    expectFailed(tester);
    // Ni el error ni el reintento tapan la cabecera.
    expect(find.text('Favoritos (Amor Patónico)'), findsOneWidget);
    expect(
      find.textContaining('Lista propia de la sección "Amor Patónico"'),
      findsOneWidget,
    );
    expect(find.text('Reintentar'), findsOneWidget);
  });
}
