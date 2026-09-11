import 'dart:async';

import '../../domain/home_domain.dart';
import '../../domain/pdp_domain.dart';
import '../../domain/profile_domain.dart';
import '../../domain/search_domain.dart';
import '../mock_data.dart';
import 'app_repository.dart';

/// Implementación mock (Fase 4): replica el prototipo síncrono sobre
/// [MockData] con estado en memoria para sesión, favoritos y carrito.
class MockAppRepository implements AppRepository {
  MockAppRepository() {
    _authController.add(_authenticated);
  }

  bool _authenticated = false;
  final StreamController<bool> _authController =
      StreamController<bool>.broadcast();

  final Set<String> _favorites = <String>{};
  int _cartItemCount = 0;

  @override
  bool get isAuthenticated => _authenticated;

  @override
  Stream<bool> get authStateChanges => _authController.stream;

  @override
  Future<void> signInAsGuest() async {
    _authenticated = true;
    _authController.add(true);
    // Al autenticarse en modo demo se precarga algún favorito y carrito.
    if (_favorites.isEmpty) _favorites.addAll(const {'5', '7'});
    _cartItemCount = 2;
  }

  @override
  Future<void> signInWithGoogle() async {
    _authenticated = true;
    _authController.add(true);
    if (_favorites.isEmpty) _favorites.addAll(const {'5', '7'});
    _cartItemCount = 2;
  }

  @override
  Future<void> signOut() async {
    _authenticated = false;
    _authController.add(false);
    _favorites.clear();
    _cartItemCount = 0;
  }

  @override
  Future<HomeContentDomain> getHomeContent() async => MockData.home;

  @override
  Future<SearchContentDomain> search({
    required String query,
    String? categoryId,
    int page = 1,
    int pageSize = 20,
  }) async {
    final normalizedQuery = query.trim().toLowerCase();
    var results = MockData.fullCatalog.where((p) {
      final matchesQuery =
          normalizedQuery.isEmpty ||
          p.name.toLowerCase().contains(normalizedQuery) ||
          p.descriptionShort.toLowerCase().contains(normalizedQuery) ||
          p.series.toLowerCase().contains(normalizedQuery);
      final matchesFilter =
          categoryId == null ||
          categoryId == 'todos' ||
          p.categoryId == categoryId;
      return matchesQuery && matchesFilter;
    }).toList();

    final start = (page - 1) * pageSize;
    results = results.skip(start).take(pageSize).toList(growable: false);
    return SearchContentDomain(
      filters: MockData.searchFilters,
      results: results,
    );
  }

  @override
  Future<PdpContentDomain?> getProductDetail(String productId) async {
    final product = MockData.productById(productId);
    return product == null ? null : MockData.pdpFor(product);
  }

  @override
  Future<Set<String>> getFavoriteIds() async => Set.unmodifiable(_favorites);

  @override
  Future<void> addFavorite(String productId) async {
    _favorites.add(productId);
  }

  @override
  Future<void> removeFavorite(String productId) async {
    _favorites.remove(productId);
  }

  @override
  Future<ProfileContentDomain> getProfile() async {
    final authenticated = _authenticated;
    final profile = MockData.profileFor(authenticated: authenticated);
    return ProfileContentDomain(
      user: profile.user,
      loyalty: profile.loyalty,
      orders: profile.orders,
      cartItems: _cartItemCount,
      wishlistCount: _favorites.length,
    );
  }

  @override
  Future<int> getCartItemCount() async => _cartItemCount;

  @override
  Future<void> addToCart(String productId, int quantity) async {
    _cartItemCount += quantity;
  }

  @override
  Future<String> requestPasswordReset(String email) async {
    throw UnimplementedError('Reset de contraseña no disponible en modo mock');
  }

  @override
  Future<String> verifyResetCode({
    required String resetTokenId,
    required String code,
  }) async {
    throw UnimplementedError('Reset de contraseña no disponible en modo mock');
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    throw UnimplementedError('Reset de contraseña no disponible en modo mock');
  }
}