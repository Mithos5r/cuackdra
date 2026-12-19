import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/cart_domain.dart';
import '../../domain/home_domain.dart';
import '../../domain/order_domain.dart';
import '../../domain/pdp_domain.dart';
import '../../domain/product.dart';
import '../../domain/profile_domain.dart';
import '../../domain/search_domain.dart';
import '../../domain/store_event.dart';
import 'mock_repository.dart';

/// Capa de repositorio (Fase 4): abstrae la fuente de datos de la app.
///
/// En modo mock (por defecto) [MockAppRepository] replica el prototipo
/// síncrono sobre `MockData`. En modo real [RemoteAppRepository] consume el
/// backend Serverpod a través de `cuackdra_client`.
abstract interface class AppRepository {
  /// Sesión: false en modo mock (toggles locales); en modo real refleja el
  /// estado del `FlutterAuthSessionManager`.
  bool get isAuthenticated;

  /// Difunde cambios de sesión para mantener los providers en sincronía.
  Stream<bool> get authStateChanges;

  /// Cambios del almacén en tiempo real (catálogo, favoritos y pedidos). En
  /// modo mock nunca emite eventos; en modo real combina el canal público
  /// (`watchCatalog`) con el del usuario cuando hay sesión.
  Stream<StoreEvent> get storeEvents;

  Future<void> signInAsGuest();

  Future<void> signInWithGoogle();

  /// Inicia sesión con email/contraseña. Devuelve `true` si el usuario quedó
  /// autenticado, `false` si las credenciales no son válidas.
  Future<bool> login(String email, String password);

  /// Paso 1 del registro: crea la solicitud de cuenta y devuelve un token
  /// opaco para [finishRegistration]. En mock el código de verificación es
  /// siempre `12345678`; en servidor se envía por email.
  Future<String> register({
    required String email,
    required String password,
    required String name,
  });

  /// Paso 2 del registro: verifica el código y completa la cuenta. Devuelve
  /// `true` si el usuario quedó autenticado tras registrarse.
  Future<bool> finishRegistration({
    required String registerToken,
    required String code,
  });

  /// Reenvía el código de verificación de un registro pendiente usando el
  /// token opaco del paso 1 (la contraseña no se conserva en el cliente).
  Future<void> resendRegistrationCode({required String registerToken});

  Future<void> signOut();

  Future<HomeContentDomain> getHomeContent();

  /// Búsqueda paginada (0-indexada, `page` 0 = primera página); [categoryId]
  /// es el slug del filtro ('todos' = todo).
  Future<SearchContentDomain> search({
    required String query,
    String? categoryId,
    int page = 0,
    int pageSize = 50,
  });

  Future<PdpContentDomain?> getProductDetail(String productId);

  /// Devuelve el conjunto de ids de producto marcados como favoritos.
  Future<Set<String>> getFavoriteIds();

  Future<void> addFavorite(String productId);

  Future<void> removeFavorite(String productId);

  /// Productos completos de la lista de favoritos.
  Future<List<Product>> getFavoriteProducts();

  /// Perfil del usuario actual (guest o autenticado) con contadores en vivo.
  Future<ProfileContentDomain> getProfile();

  /// Contador de unidades del carrito activo (0 si no aplica).
  Future<int> getCartItemCount();

  Future<void> addToCart(String productId, int quantity);

  /// Vista completa del carrito activo (líneas con producto).
  Future<CartDomain> getCartView();

  /// Cambia la cantidad de una línea del carrito.
  Future<void> updateCartItemQuantity(int cartItemId, int quantity);

  /// Elimina una línea del carrito.
  Future<void> removeCartItem(int cartItemId);

  /// Vacía el carrito activo.
  Future<void> clearCart();

  /// Historial de pedidos del usuario actual, paginado y —opcionalmente—
  /// filtrado por estado ('preparing' | 'in_transit' | 'delivered' |
  /// 'cancelled').
  Future<List<OrderListItemDomain>> getOrderList({
    String? status,
    int page = 0,
    int pageSize = 20,
  });

  /// Detalle completo de un pedido, o `null` si no existe o no pertenece al
  /// usuario.
  Future<OrderDetailDomain?> getOrderDetail(int orderId);

  /// Convierte el carrito activo en un pedido (checkout): persiste la
  /// dirección de entrega, la facturación y el método de pago, vacía el
  /// carrito y devuelve el detalle del pedido creado.
  ///
  /// Requiere sesión autenticada: lanza [SessionRequiredException] en caso
  /// contrario. [paymentMethod] es `'card'` o `'transfer'`.
  Future<OrderDetailDomain> placeOrder({
    required String receiverName,
    required String address,
    required String postalCode,
    required String city,
    required String phone,
    required String paymentMethod,
    bool billingSameAsShipping = true,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
    String? idempotencyKey,
  });

  /// Inicia un flujo de reset de contraseña: envía (o logea) el código y
  /// devuelve un token de reinicio que se usa en [verifyResetCode].
  Future<String> requestPasswordReset(String email);

  /// Verifica el código de reset y devuelve un token para [resetPassword].
  Future<String> verifyResetCode({
    required String resetTokenId,
    required String code,
  });

  /// Cambia la contraseña usando el token de [verifyResetCode].
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  });

  /// Cambia la contraseña del usuario autenticado: valida [currentPassword] y
  /// revoca las demás sesiones, dejando viva solo la sesión actual.
  ///
  /// Puede lanzar `EmailAccountLoginException` (contraseña actual incorrecta o
  /// demasiados intentos) o `EmailAccountRequestException` (política) según el
  /// contrato de `cuackAuth.changePassword`.
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });
}

/// Proveedor de la capa de datos. Por defecto usa el repositorio mock para
/// tests y previews; `main()` lo sobrescribe con la implementación real
/// (`RemoteAppRepository.initialize`) cuando se ejecuta con
/// `--dart-define=MOCK=false`.
final appRepositoryProvider = Provider<AppRepository>((ref) {
  return MockAppRepository();
});
