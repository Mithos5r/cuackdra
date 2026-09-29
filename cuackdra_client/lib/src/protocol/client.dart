/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:cuackdra_client/src/protocol/cart/cart_view.dart' as _ixg62wox;
import 'package:cuackdra_client/src/protocol/catalog/category.dart'
    as _ijm9jt69;
import 'package:cuackdra_client/src/protocol/catalog/product.dart' as _igswuzk6;
import 'package:cuackdra_client/src/protocol/catalog/product_detail.dart'
    as _iohgosv1;
import 'package:cuackdra_client/src/protocol/catalog/product_page.dart'
    as _ibn4m66i;
import 'package:cuackdra_client/src/protocol/greetings/greeting.dart'
    as _ihewta3u;
import 'package:cuackdra_client/src/protocol/home/home_dto.dart' as _i3r5vsjl;
import 'package:cuackdra_client/src/protocol/home/news_article.dart'
    as _ii9n1av3;
import 'package:cuackdra_client/src/protocol/home/top_seller.dart' as _if90a3qw;
import 'package:cuackdra_client/src/protocol/orders/order_detail.dart'
    as _idcziw17;
import 'package:cuackdra_client/src/protocol/orders/order_page.dart'
    as _iasixw43;
import 'package:cuackdra_client/src/protocol/orders/order_status.dart'
    as _in5si9g0;
import 'package:cuackdra_client/src/protocol/profile/profile_dto.dart'
    as _ir9u65c9;
import 'package:cuackdra_client/src/protocol/shared/store_update.dart'
    as _iwlvvbyl;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Administrative endpoints, available only in development.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// Loads the Cuackdra catalog, PDP content, news and demo user from the
  /// mock dataset. Only allowed when the server runs in `development` or
  /// `test` mode.
  _ida.Future<int> seed() => caller.callServerEndpoint<int>(
    'admin',
    'seed',
    {},
  );

  /// Creates or updates the demo user (duck@maspato.es) with invented data:
  /// profile, favorites, cart items, and sample orders.
  _ida.Future<void> seedDemoUser() => caller.callServerEndpoint<void>(
    'admin',
    'seedDemoUser',
    {},
  );
}

/// Curaduría de la home desde el panel de administración.
///
/// Gestiona las tres listas de productos ([CuratedShelfSlugs]) y las cuackticias:
/// qué patos salen, en qué orden y qué noticias se ven. Cuando una lista queda
/// sin curationado el feed público sirve su lista por defecto, así que vaciar una
/// lista no deja la home vacía.
///
/// Todas las métodos requieren sesión iniciada y perfil en la allowlist de
/// admins (ver [requireAdmin]).
/// {@category Endpoint}
class EndpointCuration extends _isc.EndpointRef {
  EndpointCuration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'curation';

  /// Ids de producto de la lista [slug] en el orden mostrado en la home.
  /// Incluye patos despublicados para que el panel no pierda la curationado.
  _ida.Future<List<int>> listShelf(
    String slug, {
    bool? includeUnpublished,
  }) => caller.callServerEndpoint<List<int>>(
    'curation',
    'listShelf',
    {
      'slug': slug,
      'includeUnpublished': includeUnpublished,
    },
  );

  /// Reemplaza por completo la lista [slug] con [productIds], en ese orden: la
  /// posición de cada pato es su índice en la lista. Los ids repetidos se
  /// ignoran y los que no existen en el catálogo lanzan `unknownProduct`.
  _ida.Future<void> setShelf(
    String slug,
    List<int> productIds,
  ) => caller.callServerEndpoint<void>(
    'curation',
    'setShelf',
    {
      'slug': slug,
      'productIds': productIds,
    },
  );

  /// Productos con más unidades vendidas (suma de `order_item.quantity` de los
  /// pedidos no cancelados), de más a menos vendidos. Es la precarga que usa el
  /// panel para la lista de más vendidos; con datos de prueba se puede repetir
  /// cuando se creen pedidos nuevos.
  _ida.Future<List<_if90a3qw.TopSeller>> topSellers({int? limit}) =>
      caller.callServerEndpoint<List<_if90a3qw.TopSeller>>(
        'curation',
        'topSellers',
        {'limit': limit},
      );

  /// Todas las noticias; por defecto incluye las ocultas para que el panel las
  /// pueda volver a mostrar.
  _ida.Future<List<_ii9n1av3.NewsArticle>> listNews({bool? includeHidden}) =>
      caller.callServerEndpoint<List<_ii9n1av3.NewsArticle>>(
        'curation',
        'listNews',
        {'includeHidden': includeHidden},
      );

  /// Crea una noticia. [article] se guarda con `id = null` para que el
  /// servidor asigne el siguiente id.
  _ida.Future<_ii9n1av3.NewsArticle> createNews(
    _ii9n1av3.NewsArticle article,
  ) => caller.callServerEndpoint<_ii9n1av3.NewsArticle>(
    'curation',
    'createNews',
    {'article': article},
  );

  /// Actualiza una noticia existente por su [NewsArticle.id].
  _ida.Future<_ii9n1av3.NewsArticle> updateNews(
    _ii9n1av3.NewsArticle article,
  ) => caller.callServerEndpoint<_ii9n1av3.NewsArticle>(
    'curation',
    'updateNews',
    {'article': article},
  );

  /// Borra una noticia por su id.
  _ida.Future<void> deleteNews(int id) => caller.callServerEndpoint<void>(
    'curation',
    'deleteNews',
    {'id': id},
  );

  /// Fija el orden de las noticias visibles: la posición de cada noticia es su
  /// índice en [ids]. Las noticias visibles que no estén en [ids] se dejan al
  /// final (por fecha) sin perder su flag de visibilidad.
  _ida.Future<void> setNewsOrder(List<int> ids) =>
      caller.callServerEndpoint<void>(
        'curation',
        'setNewsOrder',
        {'ids': ids},
      );

  /// Muestra u oculta una noticia sin tocar su posición.
  _ida.Future<void> setNewsVisibility(
    int id, {
    required bool visible,
  }) => caller.callServerEndpoint<void>(
    'curation',
    'setNewsVisibility',
    {
      'id': id,
      'visible': visible,
    },
  );
}

/// Staff endpoints for the admin web console. Every method requires a
/// signed-in user whose profile email is on the allowlist configured via the
/// `adminEmails` password (or the `CUACK_ADMIN_EMAILS` env var, comma
/// separated). Auth only: member management lives in the auth module, and the
/// staff table is deliberately untouched (`server_user.spy.yaml`).
/// {@category Endpoint}
class EndpointStaff extends _isc.EndpointRef {
  EndpointStaff(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'staff';

  /// Returns a page of all products (published or not), optionally filtered
  /// by category slug and sorted by [sort] (`rating`, `priceAsc`, `priceDesc`;
  /// default `newest`).
  _ida.Future<_ibn4m66i.ProductPage> listProducts({
    required int page,
    required int pageSize,
    required bool includeUnpublished,
    String? categoryId,
    String? sort,
  }) => caller.callServerEndpoint<_ibn4m66i.ProductPage>(
    'staff',
    'listProducts',
    {
      'page': page,
      'pageSize': pageSize,
      'includeUnpublished': includeUnpublished,
      'categoryId': categoryId,
      'sort': sort,
    },
  );

  /// Returns every product category (needed by the admin product form).
  _ida.Future<List<_ijm9jt69.Category>> listCategories() =>
      caller.callServerEndpoint<List<_ijm9jt69.Category>>(
        'staff',
        'listCategories',
        {},
      );

  /// Creates a new product row and returns it with its assigned [Product.id].
  _ida.Future<_igswuzk6.Product> createProduct(_igswuzk6.Product product) =>
      caller.callServerEndpoint<_igswuzk6.Product>(
        'staff',
        'createProduct',
        {'product': product},
      );

  /// Updates an existing product row (identified by [Product.id]) and returns
  /// the updated row.
  _ida.Future<_igswuzk6.Product> updateProduct(_igswuzk6.Product product) =>
      caller.callServerEndpoint<_igswuzk6.Product>(
        'staff',
        'updateProduct',
        {'product': product},
      );

  /// Soft-deletes a product (`published=false`) so historical order items keep
  /// their foreign key references intact.
  _ida.Future<void> deleteProduct(int id) => caller.callServerEndpoint<void>(
    'staff',
    'deleteProduct',
    {'id': id},
  );

  /// Uploads a product image to the public cloud storage under
  /// `images/<uuid>.<extension>` using the [extension] (without dot, e.g.
  /// `png`) and returns the URL the clients can load it from.
  ///
  /// The bytes travel as [ByteData] (base64 on the wire) instead of a
  /// `List<int>`, which Serverpod would encode as a JSON array of numbers and
  /// inflate by roughly 3.4x before it even counts against
  /// `maxRequestSize`.
  ///
  /// The returned URL points at the web server (`PublicImagesRoute`), because
  /// that is the port the public storage is served from, not the API server the
  /// clients talk to. The host, scheme and port come from the `webServer`
  /// config, so it stays correct behind a proxy or in a deployed environment.
  /// With a real cloud bucket instead of the database-backed default, the
  /// provider URL is returned, since only the provider can serve it.
  _ida.Future<String> uploadProductImage(
    _idt.ByteData bytes,
    String extension, {
    String? productId,
  }) => caller.callServerEndpoint<String>(
    'staff',
    'uploadProductImage',
    {
      'bytes': bytes,
      'extension': extension,
      'productId': productId,
    },
  );

  /// Uploads the 3D model of a product and returns the path it is served at.
  ///
  /// The admin converts the `.glb` to `.fsceneb` in the browser and sends the
  /// converted bytes, so the server never needs an importer and never stores a
  /// `.glb` that a client could not render.
  ///
  /// [autoRotate] is stored alongside the URL instead of being baked into the
  /// file: it is a presentation choice the admin can change without reuploading
  /// 4 MB, so `null` means "leave it as it was".
  _ida.Future<String> uploadProductModel(
    _idt.ByteData bytes, {
    required int productId,
    bool? autoRotate,
  }) => caller.callServerEndpoint<String>(
    'staff',
    'uploadProductModel',
    {
      'bytes': bytes,
      'productId': productId,
      'autoRotate': autoRotate,
    },
  );

  /// Removes the 3D model of a product, after clearing the fields that point at
  /// it. Returns `true` when the product had one.
  _ida.Future<bool> deleteProductModel({required int productId}) =>
      caller.callServerEndpoint<bool>(
        'staff',
        'deleteProductModel',
        {'productId': productId},
      );

  /// Sets a new [status] for the order identified by [orderId].
  _ida.Future<void> setOrderStatus(
    int orderId,
    _in5si9g0.OrderStatus status,
  ) => caller.callServerEndpoint<void>(
    'staff',
    'setOrderStatus',
    {
      'orderId': orderId,
      'status': status,
    },
  );

  /// Returns the full detail (with items) of any order in the store, or `null`
  /// if it does not exist.
  _ida.Future<_idcziw17.OrderDetail?> getOrderDetailAdmin(int id) =>
      caller.callServerEndpoint<_idcziw17.OrderDetail?>(
        'staff',
        'getOrderDetailAdmin',
        {'id': id},
      );

  /// Paginated, newest-first list of every order in the store, optionally
  /// filtered by [status].
  _ida.Future<_iasixw43.OrderPage> listOrdersAdmin({
    _in5si9g0.OrderStatus? status,
    required int page,
    required int pageSize,
  }) => caller.callServerEndpoint<_iasixw43.OrderPage>(
    'staff',
    'listOrdersAdmin',
    {
      'status': status,
      'page': page,
      'pageSize': pageSize,
    },
  );
}

/// Wraps the Email IDP methods to provide a stable, Cuackdra-specific API for
/// registration, login, email verification, and password reset flows.
/// {@category Endpoint}
class EndpointCuackAuth extends _isc.EndpointRef {
  EndpointCuackAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'cuackAuth';

  /// Step 1: creates a pending account request and triggers the verification
  /// email. Returns an opaque token the client must keep for the next steps.
  _ida.Future<String> register({
    required String email,
    required String password,
    required String name,
  }) => caller.callServerEndpoint<String>(
    'cuackAuth',
    'register',
    {
      'email': email,
      'password': password,
      'name': name,
    },
  );

  /// Step 2: verifies the email code. Returns a [registrationToken] the client
  /// must pass to [completeRegistration].
  _ida.Future<String> verifyRegistrationCode({
    required String registerToken,
    required String code,
  }) => caller.callServerEndpoint<String>(
    'cuackAuth',
    'verifyRegistrationCode',
    {
      'registerToken': registerToken,
      'code': code,
    },
  );

  /// Step 3: completes the registration with the password and the token
  /// returned by [verifyRegistrationCode].
  _ida.Future<void> completeRegistration({
    required String registerToken,
    required String verificationToken,
  }) => caller.callServerEndpoint<void>(
    'cuackAuth',
    'completeRegistration',
    {
      'registerToken': registerToken,
      'verificationToken': verificationToken,
    },
  );

  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'cuackAuth',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Step 1: initiates password reset and sends the verification code email.
  _ida.Future<String> initiatePasswordReset({required String email}) =>
      caller.callServerEndpoint<String>(
        'cuackAuth',
        'initiatePasswordReset',
        {'email': email},
      );

  /// Step 2: verifies the reset code. Returns a token for [resetPassword].
  _ida.Future<String> verifyResetCode({
    required String resetTokenId,
    required String code,
  }) => caller.callServerEndpoint<String>(
    'cuackAuth',
    'verifyResetCode',
    {
      'resetTokenId': resetTokenId,
      'code': code,
    },
  );

  /// Step 3: sets the new password with the token from [verifyResetCode].
  _ida.Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'cuackAuth',
    'resetPassword',
    {
      'token': token,
      'newPassword': newPassword,
    },
  );

  /// Cambia la contraseña del usuario autenticado.
  ///
  /// Valida la contraseña [currentPassword] contra el hash Argon2id (con
  /// rate-limit de intentos fallidos) y aplica la política de contraseñas a
  /// [newPassword]. Tras el cambio se revocan las **otras** sesiones del
  /// usuario, dejando viva únicamente la sesión que realizó el cambio (su
  /// refresh token no se toca).
  ///
  /// Puede lanzar, ya convertidas a excepciones de cliente:
  /// - [EmailAccountLoginException] con
  ///   [EmailAccountLoginExceptionReason.invalidCredentials] si la contraseña
  ///   actual es incorrecta o la cuenta no tiene password de email.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] tras demasiados
  ///   intentos fallidos.
  /// - [EmailAccountRequestException] con
  ///   [EmailAccountRequestExceptionReason.policyViolation] si la nueva no
  ///   cumple la política.
  _ida.Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'cuackAuth',
    'changePassword',
    {
      'currentPassword': currentPassword,
      'newPassword': newPassword,
    },
  );
}

/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// {@category Endpoint}
class EndpointGoogleIdp extends _iaic.EndpointGoogleIdpBase {
  EndpointGoogleIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'googleIdp';

  /// Validates a Google ID token and either logs in the associated user or
  /// creates a new user account if the Google account ID is not yet known.
  ///
  /// If a new user is created an associated [UserProfile] is also created.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String idToken,
    required String? accessToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'login',
    {
      'idToken': idToken,
      'accessToken': accessToken,
    },
  );

  /// Validates a Google authorization code from the web OAuth2 PKCE flow and
  /// either logs in the associated user or creates a new account.
  ///
  /// This is the web counterpart of [login], which accepts an ID token directly
  /// (used on native platforms via the `google_sign_in` package).
  ///
  /// If a new user is created an associated [UserProfile] is also created.
  @override
  _ida.Future<_iacc.AuthSuccess> loginWithCode({
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'loginWithCode',
    {
      'code': code,
      'codeVerifier': codeVerifier,
      'redirectUri': redirectUri,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'googleIdp',
    'hasAccount',
    {},
  );
}

/// Concrete, application-level JWT token refresh endpoint for Cuackdra.
///
/// The base [RefreshJwtTokensEndpoint] is abstract and must be subclassed by
/// the app so the auth session manager can rotate expired access tokens. The
/// endpoint is registered as `refreshJwtTokens` in the generated dispatch
/// (see `lib/src/generated/endpoints.dart`).
/// {@category Endpoint}
class EndpointCuackRefreshJwtTokens extends _iacc.EndpointRefreshJwtTokens {
  EndpointCuackRefreshJwtTokens(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'cuackRefreshJwtTokens';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'cuackRefreshJwtTokens',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// User-scoped shopping cart management. Sin sesión el carrito se asocia a un
/// [anonymousId] generado por el cliente; al iniciar sesión [mergeGuestCart]
/// fusiona ese carrito con el del usuario.
/// {@category Endpoint}
class EndpointCart extends _isc.EndpointRef {
  EndpointCart(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'cart';

  /// Silently ignores the [anonymousId] when the session is signed in.
  _ida.Future<_ixg62wox.CartView> getCart({String? anonymousId}) =>
      caller.callServerEndpoint<_ixg62wox.CartView>(
        'cart',
        'getCart',
        {'anonymousId': anonymousId},
      );

  /// Adds [quantity] of [productId] to the cart, or increments the quantity if
  /// the product is already present. Returns the updated cart.
  _ida.Future<_ixg62wox.CartView> addItem({
    required int productId,
    required int quantity,
    String? anonymousId,
  }) => caller.callServerEndpoint<_ixg62wox.CartView>(
    'cart',
    'addItem',
    {
      'productId': productId,
      'quantity': quantity,
      'anonymousId': anonymousId,
    },
  );

  /// Sets the quantity of the given line item; a quantity of `0` removes it.
  /// Returns the updated cart.
  _ida.Future<_ixg62wox.CartView> updateQuantity({
    required int cartItemId,
    required int quantity,
    String? anonymousId,
  }) => caller.callServerEndpoint<_ixg62wox.CartView>(
    'cart',
    'updateQuantity',
    {
      'cartItemId': cartItemId,
      'quantity': quantity,
      'anonymousId': anonymousId,
    },
  );

  /// Removes a line item from the cart. Returns the updated cart.
  _ida.Future<_ixg62wox.CartView> removeItem(
    int cartItemId, {
    String? anonymousId,
  }) => caller.callServerEndpoint<_ixg62wox.CartView>(
    'cart',
    'removeItem',
    {
      'cartItemId': cartItemId,
      'anonymousId': anonymousId,
    },
  );

  /// Empties the cart. Returns the updated (empty) cart.
  _ida.Future<_ixg62wox.CartView> clear({String? anonymousId}) =>
      caller.callServerEndpoint<_ixg62wox.CartView>(
        'cart',
        'clear',
        {'anonymousId': anonymousId},
      );

  /// Migrates the guest cart identified by [anonymousId] into the cart of the
  /// signed-in user, summing quantities and deleting the guest cart. Returns
  /// the updated user cart.
  _ida.Future<_ixg62wox.CartView> mergeGuestCart({
    required String anonymousId,
  }) => caller.callServerEndpoint<_ixg62wox.CartView>(
    'cart',
    'mergeGuestCart',
    {'anonymousId': anonymousId},
  );
}

/// Paginated access to the product catalog.
/// {@category Endpoint}
class EndpointCatalog extends _isc.EndpointRef {
  EndpointCatalog(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'catalog';

  /// Returns a page of published products, optionally filtered by category
  /// slug and sorted by [sort] (`rating`, `priceAsc`, `priceDesc`; default
  /// `newest`).
  _ida.Future<_ibn4m66i.ProductPage> listProducts({
    required int page,
    required int pageSize,
    String? categoryId,
    String? sort,
  }) => caller.callServerEndpoint<_ibn4m66i.ProductPage>(
    'catalog',
    'listProducts',
    {
      'page': page,
      'pageSize': pageSize,
      'categoryId': categoryId,
      'sort': sort,
    },
  );

  /// Returns the PDP payload for a published product, or `null` if it does
  /// not exist.
  _ida.Future<_iohgosv1.ProductDetail?> getProduct(int id) =>
      caller.callServerEndpoint<_iohgosv1.ProductDetail?>(
        'catalog',
        'getProduct',
        {'id': id},
      );
}

/// User-scoped favorites management.
/// {@category Endpoint}
class EndpointFavorites extends _isc.EndpointRef {
  EndpointFavorites(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'favorites';

  /// Returns the product IDs the current user has marked as favorite.
  _ida.Future<List<int>> getIds() => caller.callServerEndpoint<List<int>>(
    'favorites',
    'getIds',
    {},
  );

  /// Adds [productId] to favorites if it is not already there, or removes it
  /// if it is. Returns `true` if the product is now a favorite after the call.
  _ida.Future<bool> toggle(int productId) => caller.callServerEndpoint<bool>(
    'favorites',
    'toggle',
    {'productId': productId},
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ihewta3u.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ihewta3u.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Home feed: novedades, más vendidos, favoritos y cuackticias.
///
/// Las listas son curables desde el panel de administración. Cuando una lista
/// no está curada se sirve su lista por defecto para que la home nunca quede
/// vacía; ver [HomeFeedBuilder] para el detalle de esos valores por defecto.
/// {@category Endpoint}
class EndpointHome extends _isc.EndpointRef {
  EndpointHome(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'home';

  /// Devuelve las listas de la home respetando la curaduría del admin.
  _ida.Future<_i3r5vsjl.HomeFeed> feed() =>
      caller.callServerEndpoint<_i3r5vsjl.HomeFeed>(
        'home',
        'feed',
        {},
      );
}

/// User-scoped order management.
/// {@category Endpoint}
class EndpointOrder extends _isc.EndpointRef {
  EndpointOrder(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'order';

  /// Converts the user's current cart into an order: snapshots the prices and
  /// Cuack points, empties the cart, increments `ordersMade` and credits
  /// `cuacksClub`. Throws [CuackServerException] with code `emptyCart` when the
  /// cart has no items.
  ///
  /// The shipping address, billing details and payment method come from the
  /// checkout flow and are stored on the order row for display in the order
  /// detail / confirmation screens.
  _ida.Future<_idcziw17.OrderDetail> create({
    required String receiverName,
    required String shippingAddress,
    required String shippingPostalCode,
    required String shippingCity,
    required String shippingPhone,
    required String paymentMethod,
    required bool billingSameAsShipping,
    String? billingName,
    String? billingTaxId,
    String? billingPostalCode,
    String? billingAddress,
  }) => caller.callServerEndpoint<_idcziw17.OrderDetail>(
    'order',
    'create',
    {
      'receiverName': receiverName,
      'shippingAddress': shippingAddress,
      'shippingPostalCode': shippingPostalCode,
      'shippingCity': shippingCity,
      'shippingPhone': shippingPhone,
      'paymentMethod': paymentMethod,
      'billingSameAsShipping': billingSameAsShipping,
      'billingName': billingName,
      'billingTaxId': billingTaxId,
      'billingPostalCode': billingPostalCode,
      'billingAddress': billingAddress,
    },
  );

  /// Returns the order detail, or `null` if it does not exist or belongs to
  /// another user.
  _ida.Future<_idcziw17.OrderDetail?> get(int id) =>
      caller.callServerEndpoint<_idcziw17.OrderDetail?>(
        'order',
        'get',
        {'id': id},
      );

  /// Paginated, newest-first order history for the current user, optionally
  /// filtered by [status].
  _ida.Future<_iasixw43.OrderPage> list({
    _in5si9g0.OrderStatus? status,
    required int page,
    required int pageSize,
  }) => caller.callServerEndpoint<_iasixw43.OrderPage>(
    'order',
    'list',
    {
      'status': status,
      'page': page,
      'pageSize': pageSize,
    },
  );
}

/// Returns the aggregated profile view for the authenticated user.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// Returns the complete [Profile] for the current user.
  _ida.Future<_ir9u65c9.Profile> get() =>
      caller.callServerEndpoint<_ir9u65c9.Profile>(
        'profile',
        'get',
        {},
      );
}

/// Case-insensitive, paginated product search.
/// {@category Endpoint}
class EndpointSearch extends _isc.EndpointRef {
  EndpointSearch(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'search';

  /// Filters published products by [query] (name, description or series) and
  /// optional category [categoryId] slug.
  _ida.Future<_ibn4m66i.ProductPage> search({
    required String query,
    String? categoryId,
    required int page,
    required int pageSize,
  }) => caller.callServerEndpoint<_ibn4m66i.ProductPage>(
    'search',
    'search',
    {
      'query': query,
      'categoryId': categoryId,
      'page': page,
      'pageSize': pageSize,
    },
  );
}

/// Punto único para que los clientes reciban cambios del almacén en tiempo
/// real (catálogo, pedidos y favoritos). Serverpod gestiona una única conexión
/// WebSocket (Message Central) reutilizada por todos los streams del proceso.
/// {@category Endpoint}
class EndpointStoreEvents extends _isc.EndpointRef {
  EndpointStoreEvents(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'storeEvents';

  /// Público: catálogo. Cualquier cliente (incluso sin sesión).
  _ida.Stream<_iwlvvbyl.StoreUpdate> watchCatalog() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iwlvvbyl.StoreUpdate>,
        _iwlvvbyl.StoreUpdate
      >(
        'storeEvents',
        'watchCatalog',
        {},
        {},
      );

  /// Privado del usuario actual (favoritos, pedidos propios). Requiere sesión,
  /// no es necesario ser admin.
  _ida.Stream<_iwlvvbyl.StoreUpdate> watchMyUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iwlvvbyl.StoreUpdate>,
        _iwlvvbyl.StoreUpdate
      >(
        'storeEvents',
        'watchMyUpdates',
        {},
        {},
      );

  /// Staff (solo admins): pedidos y cambios de catálogo. Requiere admin.
  _ida.Stream<_iwlvvbyl.StoreUpdate> watchStaff() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iwlvvbyl.StoreUpdate>,
        _iwlvvbyl.StoreUpdate
      >(
        'storeEvents',
        'watchStaff',
        {},
        {},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _iaic.Caller(client);
    auth = _iacc.Caller(client);
  }

  late final _iaic.Caller serverpod_auth_idp;

  late final _iacc.Caller auth;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    admin = EndpointAdmin(this);
    curation = EndpointCuration(this);
    staff = EndpointStaff(this);
    cuackAuth = EndpointCuackAuth(this);
    emailIdp = EndpointEmailIdp(this);
    googleIdp = EndpointGoogleIdp(this);
    cuackRefreshJwtTokens = EndpointCuackRefreshJwtTokens(this);
    cart = EndpointCart(this);
    catalog = EndpointCatalog(this);
    favorites = EndpointFavorites(this);
    greeting = EndpointGreeting(this);
    home = EndpointHome(this);
    order = EndpointOrder(this);
    profile = EndpointProfile(this);
    search = EndpointSearch(this);
    storeEvents = EndpointStoreEvents(this);
    modules = Modules(this);
  }

  late final EndpointAdmin admin;

  late final EndpointCuration curation;

  late final EndpointStaff staff;

  late final EndpointCuackAuth cuackAuth;

  late final EndpointEmailIdp emailIdp;

  late final EndpointGoogleIdp googleIdp;

  late final EndpointCuackRefreshJwtTokens cuackRefreshJwtTokens;

  late final EndpointCart cart;

  late final EndpointCatalog catalog;

  late final EndpointFavorites favorites;

  late final EndpointGreeting greeting;

  late final EndpointHome home;

  late final EndpointOrder order;

  late final EndpointProfile profile;

  late final EndpointSearch search;

  late final EndpointStoreEvents storeEvents;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'admin': admin,
    'curation': curation,
    'staff': staff,
    'cuackAuth': cuackAuth,
    'emailIdp': emailIdp,
    'googleIdp': googleIdp,
    'cuackRefreshJwtTokens': cuackRefreshJwtTokens,
    'cart': cart,
    'catalog': catalog,
    'favorites': favorites,
    'greeting': greeting,
    'home': home,
    'order': order,
    'profile': profile,
    'search': search,
    'storeEvents': storeEvents,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'auth': modules.auth,
  };
}
