import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/store_event.dart';
import '../../favorites/riverpod/favorites_provider.dart';
import '../../home/riverpod/home_provider.dart';
import '../../order_detail/riverpod/order_detail_provider.dart';
import '../../orders/riverpod/orders_provider.dart';
import '../../pdp/riverpod/pdp_provider.dart';
import '../../profile/riverpod/profile_provider.dart';
import 'favorites_provider.dart';

/// Estado de la conexión en tiempo real con el almacén.
enum StoreEventsConnection { connecting, connected, disconnected }

/// Mantiene la UI en sincronía con los cambios en vivo del almacén. Escucha el
/// stream de la capa de datos y, según el evento, invalida los providers cuyos
/// datos hayan cambiado. Si el stream muere (corte de red, sesión caducada,
/// timeout) se resuscribe con backoff exponencial para no dejar la app con
/// datos obsoletos para siempre. En modo mock el stream nunca emite, así que
/// permanece en "connecting" sin molestar.
final storeEventsSyncProvider =
    NotifierProvider<StoreEventsSyncNotifier, StoreEventsConnection>(
      StoreEventsSyncNotifier.new,
    );

class StoreEventsSyncNotifier extends Notifier<StoreEventsConnection> {
  StreamSubscription<StoreEvent>? _subscription;
  Timer? _retryTimer;
  var _disposed = false;
  var _retryAttempt = 0;

  static const _initialRetryDelay = Duration(seconds: 1);
  static const _maxRetryDelay = Duration(seconds: 30);

  @override
  StoreEventsConnection build() {
    _disposed = false;
    ref.onDispose(() {
      _disposed = true;
      _retryTimer?.cancel();
      _retryTimer = null;
      _subscription?.cancel();
      _subscription = null;
    });
    final repo = ref.watch(appRepositoryProvider);
    _subscribe(repo);
    return StoreEventsConnection.connecting;
  }

  void _subscribe(AppRepository repo) {
    _subscription?.cancel();
    _subscription = null;
    _retryTimer?.cancel();
    _retryTimer = null;
    if (_disposed) return;

    state = StoreEventsConnection.connecting;
    _subscription = repo.storeEvents.listen(
      (event) {
        if (_disposed) return;
        _retryAttempt = 0;
        if (state != StoreEventsConnection.connected) {
          state = StoreEventsConnection.connected;
        }
        _invalidateFor(ref, event);
      },
      onError: (Object _) {
        _handleDisconnect();
      },
      onDone: () {
        _handleDisconnect();
      },
    );
    // La suscripción se creó sin lanzar: consideramos la conexión establecida.
    // Si el primer evento tarda, la UI no muestra "sin conexión" de forma
    // prematura; el error/onDone son los que marcan la caída real.
    if (!_disposed) {
      state = StoreEventsConnection.connected;
    }
  }

  void _handleDisconnect() {
    if (_disposed) return;
    _subscription?.cancel();
    _subscription = null;
    state = StoreEventsConnection.disconnected;
    _scheduleRetry();
  }

  void _scheduleRetry() {
    if (_disposed) return;
    _retryTimer?.cancel();
    final delay = _retryDelay(_retryAttempt);
    _retryAttempt += 1;
    _retryTimer = Timer(delay, () {
      if (_disposed) return;
      _subscribe(ref.read(appRepositoryProvider));
    });
  }

  static Duration _retryDelay(int attempt) {
    // 1s, 2s, 4s, 8s, 16s, 30s (cap)
    final seconds = _initialRetryDelay.inSeconds * (1 << attempt.clamp(0, 10));
    final capped = seconds.clamp(
      _initialRetryDelay.inSeconds,
      _maxRetryDelay.inSeconds,
    );
    return Duration(seconds: capped);
  }
}

void _invalidateFor(Ref ref, StoreEvent event) {
  for (final target in storeUpdateTargets(event)) {
    switch (target) {
      case StoreUpdateTarget.home:
        ref.invalidate(homeContentProvider);
      case StoreUpdateTarget.pdp:
        if (event.productId != null) {
          ref.invalidate(pdpProductProvider(event.productId!));
        }
      case StoreUpdateTarget.favorites:
        ref.invalidate(favoriteProductIdsProvider);
        ref.invalidate(favoriteProductsProvider);
      case StoreUpdateTarget.orders:
        ref.invalidate(ordersAllProvider);
      case StoreUpdateTarget.orderDetail:
        if (event.orderId != null) {
          ref.invalidate(orderDetailProvider(event.orderId!));
        }
      case StoreUpdateTarget.profile:
        ref.invalidate(profileContentProvider);
    }
  }
}
