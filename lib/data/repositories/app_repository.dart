import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/home_domain.dart';
import '../../domain/pdp_domain.dart';
import '../../domain/profile_domain.dart';
import '../../domain/search_domain.dart';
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

  Future<void> signInAsGuest();

  Future<void> signInWithGoogle();

  Future<void> signOut();

  Future<HomeContentDomain> getHomeContent();

  /// Búsqueda paginada; [categoryId] es el slug del filtro ('todos' = todo).
  Future<SearchContentDomain> search({
    required String query,
    String? categoryId,
    int page = 1,
    int pageSize = 20,
  });

  Future<PdpContentDomain?> getProductDetail(String productId);

  /// Devuelve el conjunto de ids de producto marcados como favoritos.
  Future<Set<String>> getFavoriteIds();

  Future<void> addFavorite(String productId);

  Future<void> removeFavorite(String productId);

  /// Perfil del usuario actual (guest o autenticado) con contadores en vivo.
  Future<ProfileContentDomain> getProfile();

  /// Contador de unidades del carrito activo (0 si no aplica).
  Future<int> getCartItemCount();

  Future<void> addToCart(String productId, int quantity);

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
}

/// Proveedor de la capa de datos. Por defecto usa el repositorio mock para
/// tests y previews; `main()` lo sobrescribe con la implementación real
/// (`RemoteAppRepository.initialize`) cuando se ejecuta con
/// `--dart-define=MOCK=false`.
final appRepositoryProvider = Provider<AppRepository>((ref) {
  return MockAppRepository();
});