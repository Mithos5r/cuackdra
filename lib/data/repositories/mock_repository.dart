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

  static const String _mockCode = '123456';
  final Map<String, String> _accounts = <String, String>{
    'socio@cuackdra.test': 'cuackdra123',
  };
  String? _pendingRegisterToken;
  String? _pendingResetToken;
  bool _resetCodeValid = false;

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
  Future<bool> login(String email, String password) async {
    final current = _accounts[email.trim().toLowerCase()];
    if (current == null || current != password) return false;

    _authenticated = true;
    _authController.add(true);
    if (_favorites.isEmpty) _favorites.addAll(const {'5', '7'});
    _cartItemCount = 2;
    return true;
  }

  @override
  Future<String> register({
    required String email,
    required String password,
    required String name,
  }) async {
    final normalized = email.trim().toLowerCase();
    if (_accounts.containsKey(normalized)) {
      throw StateError('La cuenta ya está registrada');
    }
    _accounts[normalized] = password;
    _pendingRegisterToken = 'reg-$normalized';
    return _pendingRegisterToken!;
  }

  @override
  Future<bool> finishRegistration({
    required String registerToken,
    required String code,
  }) async {
    if (_pendingRegisterToken != registerToken || code != _mockCode) {
      throw StateError('Código de verificación inválido');
    }
    _pendingRegisterToken = null;
    _authenticated = true;
    _authController.add(true);
    if (_favorites.isEmpty) _favorites.addAll(const {'5', '7'});
    _cartItemCount = 2;
    return true;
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
    int page = 0,
    int pageSize = 50,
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

    final start = page * pageSize;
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
    final normalized = email.trim().toLowerCase();
    if (!_accounts.containsKey(normalized)) {
      throw StateError('No hay cuenta registrada para este correo');
    }
    _pendingResetToken = 'reset-$normalized';
    _resetCodeValid = true;
    return _pendingResetToken!;
  }

  @override
  Future<String> verifyResetCode({
    required String resetTokenId,
    required String code,
  }) async {
    if (_pendingResetToken != resetTokenId || code != _mockCode) {
      throw StateError('Código de verificación inválido');
    }
    _resetCodeValid = true;
    return 'finish-$_pendingResetToken';
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    if (!_resetCodeValid || token != 'finish-$_pendingResetToken') {
      throw StateError('Token de reset inválido');
    }
    _resetCodeValid = false;
    _pendingResetToken = null;
    _authenticated = false;
    _authController.add(false);
  }
}