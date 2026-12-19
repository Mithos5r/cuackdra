import 'dart:async';

import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';

import '../util/errors.dart';
import 'news_editor_screen.dart';
import 'orders_screen.dart';
import 'products_screen.dart';
import 'shelf_editor_screen.dart';

/// Consola admin: NavigationRail (deskop/web) con las secciones Patos,
/// Pedidos y las tres listas curadas de la home más las cuackticias, y logout.
/// Suscribe el stream de staff para refrescar las secciones en vivo cada vez
/// que algo cambia en el almacén (catálogo, estados de pedido o curaduría).
class ShellScreen extends StatefulWidget {
  final cuackdra.Client client;
  final Future<void> Function() onLogout;

  const ShellScreen({super.key, required this.client, required this.onLogout});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _index = 0;

  /// Revisión de eventos de staff: cada `StoreUpdate` recibido la incrementa
  /// para que las secciones escuchen y recarguen sus datos.
  final _revision = ValueNotifier<int>(0);
  StreamSubscription<cuackdra.StoreUpdate>? _staffSub;

  @override
  void initState() {
    super.initState();
    _staffSub = widget.client.storeEvents.watchStaff().listen(
      (_) => _revision.value++,
      onError: (Object error) {
        // El stream muere si la sesión caduca o si la cuenta pierde los
        // permisos de staff: se avisa en vez de fallar en silencio.
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Se perdió la conexión con los eventos en vivo. '
              '${adminErrorMessage(error)}',
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _staffSub?.cancel();
    _revision.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      ProductsScreen(client: widget.client, revision: _revision),
      OrdersScreen(client: widget.client, revision: _revision),
      for (final shelf in CuratedShelf.values)
        ShelfEditorScreen(
          // Sin key, las tres listas comparten `runtimeType` y Flutter
          // reutiliza el State de la primera: al cambiar de destino se vería
          // siempre la primera lista elegida.
          key: ValueKey('shelf-${shelf.slug}'),
          client: widget.client,
          shelf: shelf,
          revision: _revision,
        ),
      NewsEditorScreen(client: widget.client, revision: _revision),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.egg_alt, color: Color(0xFFD4AF37)),
            SizedBox(width: 8),
            Text('Cuackdra Admin'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Salir',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              try {
                await widget.onLogout();
              } catch (_) {
                // El fallo de red no debe dejar sesión local abierta.
              }
            },
          ),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.egg_outlined),
                selectedIcon: Icon(Icons.egg_alt),
                label: Text('Patos'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long),
                label: Text('Pedidos'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.new_releases_outlined),
                selectedIcon: Icon(Icons.new_releases),
                label: Text('Novedades'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.trending_up_outlined),
                selectedIcon: Icon(Icons.trending_up),
                label: Text('Más vendidos'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.favorite_outline),
                selectedIcon: Icon(Icons.favorite),
                label: Text('Favoritos'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.campaign_outlined),
                selectedIcon: Icon(Icons.campaign),
                label: Text('Cuacktias'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: screens[_index]),
        ],
      ),
    );
  }
}
