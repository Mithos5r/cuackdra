import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';

import '../util/errors.dart';
import '../util/formatters.dart';

/// Sección "Pedidos": lista todos los pedidos (todas las tiendas), con filtro
/// por estado, detalle de items y cambio de estado vía dropdown. Se recarga en
/// vivo ante cambios publicados por [revision].
class OrdersScreen extends StatefulWidget {
  final cuackdra.Client client;
  final Listenable? revision;

  const OrdersScreen({super.key, required this.client, this.revision});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  static const _pageSize = 50;

  cuackdra.OrderPage? _orders;
  Object? _ordersError;
  bool _loading = false;
  final List<cuackdra.OrderView> _extra = [];
  cuackdra.OrderStatus? _statusFilter;
  int _nextPage = 1;
  bool _hasMore = false;
  bool _loadingMore = false;

  /// Se incrementa en cada recarga para descartar respuestas de paginaciones
  /// antiguas que lleguen tarde.
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _reload();
    widget.revision?.addListener(_reload);
  }

  @override
  void dispose() {
    widget.revision?.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    if (!mounted) return;
    final generation = ++_generation;
    setState(() {
      _extra.clear();
      _nextPage = 1;
      _hasMore = false;
      _loadingMore = false;
      _loading = true;
      _ordersError = null;
    });
    _fetch(0).then((page) {
      if (!mounted || generation != _generation) return;
      setState(() {
        _orders = page;
        _hasMore = page.hasMore;
        _loading = false;
      });
    }).catchError((Object e) {
      if (!mounted || generation != _generation) return;
      setState(() {
        _ordersError = e;
        _loading = false;
      });
    });
  }

  Future<cuackdra.OrderPage> _fetch(int page) {
    return widget.client.staff.listOrdersAdmin(
      status: _statusFilter,
      page: page,
      pageSize: _pageSize,
    );
  }

  Future<void> _loadMore() async {
    if (_loadingMore || !_hasMore) return;
    final generation = _generation;
    final page = _nextPage;
    setState(() => _loadingMore = true);
    try {
      final loaded = await _fetch(page);
      if (!mounted || generation != _generation) return;
      setState(() {
        _extra.addAll(loaded.items);
        _nextPage = page + 1;
        _hasMore = loaded.hasMore;
      });
    } catch (e) {
      if (!mounted || generation != _generation) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'No se pudieron cargar más pedidos. ${adminErrorMessage(e)}',
          ),
        ),
      );
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loadingMore = false);
      }
    }
  }

  Future<void> _openDetail(cuackdra.OrderView order) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OrderDetailScreen(
          client: widget.client,
          orderId: order.id,
          revision: widget.revision,
        ),
      ),
    );
    if (!mounted) return;
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 16, 8),
          child: Row(
            children: [
              Text(
                'Pedidos',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const Spacer(),
              DropdownButton<cuackdra.OrderStatus?>(
                value: _statusFilter,
                hint: const Text('Todos los estados'),
                items: [
                  const DropdownMenuItem<cuackdra.OrderStatus?>(
                    value: null,
                    child: Text('Todos los estados'),
                  ),
                  for (final s in cuackdra.OrderStatus.values)
                    DropdownMenuItem<cuackdra.OrderStatus?>(
                      value: s,
                      child: Text(orderStatusLabel(s)),
                    ),
                ],
                onChanged: (v) {
                  setState(() => _statusFilter = v);
                  _reload();
                },
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Recargar',
                icon: const Icon(Icons.refresh),
                onPressed: _reload,
              ),
            ],
          ),
        ),
        Expanded(child: _buildList()),
      ],
    );
  }

  Widget _buildList() {
    if (_orders == null && _loading) {
      return Center(
        child: Semantics(
          label: 'Cargando pedidos',
          liveRegion: true,
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (_ordersError != null && _orders == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No se pudieron cargar los pedidos. '
              '${adminErrorMessage(_ordersError)}',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _reload,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    final orders = [...?_orders?.items, ..._extra];
    if (orders.isEmpty && !_loading) {
      return const Center(child: Text('No hay pedidos.'));
    }
    return Stack(
      children: [
        ListView.separated(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          itemCount: orders.length + (_hasMore ? 1 : 0),
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, i) {
            if (i == orders.length) {
              return Center(
                child: _loadingMore
                    ? Semantics(
                        label: 'Cargando más pedidos',
                        child: CircularProgressIndicator(),
                      )
                    : OutlinedButton(
                        onPressed: _loadMore,
                        child: const Text('Cargar más pedidos'),
                      ),
              );
            }
            final o = orders[i];
            final color = _statusColor(o.status);
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: color.withValues(alpha: 0.15),
                  child: Text(
                    '${o.id}',
                    style: TextStyle(color: color, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(o.label),
                subtitle: Text(
                  '${formatCents(o.totalCents)} · '
                  '${o.itemCount} itemes · '
                  '${o.receiverName ?? '—'} · '
                  '${formatDateTime(o.createdAt)}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _StatusBadge(status: o.status),
                    IconButton(
                      tooltip: 'Ver detalle',
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () => _openDetail(o),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        if (_loading)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(),
          ),
      ],
    );
  }

  Color _statusColor(cuackdra.OrderStatus s) {
    return switch (s) {
      cuackdra.OrderStatus.preparing => Colors.orange.shade800,
      cuackdra.OrderStatus.in_transit => Colors.blue.shade700,
      cuackdra.OrderStatus.delivered => Colors.green.shade700,
      cuackdra.OrderStatus.cancelled => Theme.of(context).colorScheme.error,
    };
  }
}

class _StatusBadge extends StatelessWidget {
  final cuackdra.OrderStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      cuackdra.OrderStatus.preparing => Colors.orange.shade800,
      cuackdra.OrderStatus.in_transit => Colors.blue.shade700,
      cuackdra.OrderStatus.delivered => Colors.green.shade700,
      cuackdra.OrderStatus.cancelled => Theme.of(context).colorScheme.error,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        orderStatusLabel(status),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

/// Detalle de un pedido para admin: datos de envío/facturación, items con
/// producto incluido y dropdown para cambiar el estado. Se refresca en vivo si
/// [revision] lo notifica (p. ej. un cambio de estado desde otro panel).
class OrderDetailScreen extends StatefulWidget {
  final cuackdra.Client client;
  final int orderId;
  final Listenable? revision;

  const OrderDetailScreen({
    super.key,
    required this.client,
    required this.orderId,
    this.revision,
  });

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  cuackdra.OrderDetail? _detail;
  Object? _error;
  bool _loading = false;
  bool _savingStatus = false;

  @override
  void initState() {
    super.initState();
    _refresh();
    widget.revision?.addListener(_refresh);
  }

  @override
  void dispose() {
    widget.revision?.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() {
    if (!mounted) return;
    setState(() => _loading = true);
    _fetch().then((detail) {
      if (!mounted) return;
      setState(() {
        _detail = detail;
        _error = null;
        _loading = false;
      });
    }).catchError((Object e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    });
  }

  Future<cuackdra.OrderDetail?> _fetch() {
    return widget.client.staff.getOrderDetailAdmin(widget.orderId);
  }

  Future<void> _setStatus(cuackdra.OrderStatus status) async {
    if (_savingStatus) return;
    setState(() => _savingStatus = true);
    try {
      await widget.client.staff.setOrderStatus(widget.orderId, status);
    } catch (e) {
      if (!mounted) return;
      setState(() => _savingStatus = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No se pudo cambiar el estado. ${adminErrorMessage(e)}'),
        ),
      );
      return;
    }
    if (!mounted) return;
    setState(() => _savingStatus = false);
    _refresh();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pedido ${widget.orderId} → ${orderStatusLabel(status)}'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text('Pedido ORD-${widget.orderId}')),
      body: _buildBody(textTheme),
    );
  }

  Widget _buildBody(TextTheme textTheme) {
    if (_detail == null && _loading) {
      return Center(
        child: Semantics(
          label: 'Cargando pedido',
          liveRegion: true,
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (_error != null && _detail == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No se pudo cargar el pedido. ${adminErrorMessage(_error)}',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _refresh,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }
    final detail = _detail;
    if (detail == null) {
      return const Center(child: Text('Pedido no encontrado.'));
    }
    final order = detail.order;
    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Row(
              children: [
                Text('Estado', style: textTheme.titleMedium),
                const Spacer(),
                DropdownButton<cuackdra.OrderStatus>(
                  value: order.status,
                  items: [
                    for (final s in cuackdra.OrderStatus.values)
                      DropdownMenuItem<cuackdra.OrderStatus>(
                        value: s,
                        child: Text(orderStatusLabel(s)),
                      ),
                  ],
                  onChanged: _savingStatus
                      ? null
                      : (v) => v != null ? _setStatus(v) : null,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _InfoCard(
              title: 'Resumen',
              rows: [
                ('Total', formatCents(order.totalCents)),
                ('Cuacks ganados', '${detail.cuacksEarned}'),
                ('Creado', formatDateTime(order.createdAt)),
              ],
            ),
            const SizedBox(height: 16),
            _InfoCard(
              title: 'Envío',
              rows: [
                ('Receptor', detail.receiverName ?? '—'),
                ('Dirección', detail.shippingAddress ?? '—'),
                ('CP', detail.shippingPostalCode ?? '—'),
                ('Ciudad', detail.shippingCity ?? '—'),
                ('Teléfono', detail.shippingPhone ?? '—'),
              ],
            ),
            const SizedBox(height: 16),
            _InfoCard(
              title: 'Facturación',
              rows: [
                ('Mismo que envío', detail.billingSameAsShipping ? 'Sí' : 'No'),
                ('Nombre', detail.billingName ?? '—'),
                ('NIF', detail.billingTaxId ?? '—'),
                ('Dirección', detail.billingAddress ?? '—'),
                ('CP', detail.billingPostalCode ?? '—'),
                ('Pago', order.paymentMethod ?? '—'),
              ],
            ),
            const SizedBox(height: 24),
            Text('Items', style: textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final item in detail.items)
              Card(
                child: ListTile(
                  dense: true,
                  title: Text(item.product?.name ?? 'Producto #${item.productId}'),
                  subtitle: Text(
                    '${item.quantity} × ${formatCents(item.unitPriceCents)}',
                  ),
                  trailing: Text(
                    formatCents(item.quantity * item.unitPriceCents),
                    style: textTheme.labelLarge,
                  ),
                ),
              ),
          ],
        ),
        if (_loading)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(),
          ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<(String, String)> rows;

  const _InfoCard({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final (label, value) in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text(
                        label,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    Expanded(child: Text(value)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
