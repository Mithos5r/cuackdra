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
import 'package:cuackdra_client/src/protocol/cart/cart_view.dart' as _ixg62wox;
import 'package:cuackdra_client/src/protocol/catalog/product_detail.dart'
    as _iohgosv1;
import 'package:cuackdra_client/src/protocol/catalog/product_page.dart'
    as _ibn4m66i;
import 'package:cuackdra_client/src/protocol/greetings/greeting.dart'
    as _ihewta3u;
import 'package:cuackdra_client/src/protocol/home/home_dto.dart' as _i3r5vsjl;
import 'package:cuackdra_client/src/protocol/orders/order_detail.dart'
    as _idcziw17;
import 'package:cuackdra_client/src/protocol/orders/order_page.dart'
    as _iasixw43;
import 'package:cuackdra_client/src/protocol/orders/order_status.dart'
    as _in5si9g0;
import 'package:cuackdra_client/src/protocol/profile/profile_dto.dart'
    as _ir9u65c9;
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

  /// Loads the Cuackdra catalog, PDP content and news from the mock dataset.
  /// Only allowed when the server runs in `development` or `test` mode.
  _ida.Future<int> seed() => caller.callServerEndpoint<int>(
    'admin',
    'seed',
    {},
  );
}

/// [serverpod_auth_core_client.EndpointRefreshJwtTokens] does not expose its
/// call target, so the top-level client wires a concrete implementation here.
/// Only reached when a JWT access token needs to be refreshed (401 or near
/// expiry); the server registers the matching route as `refreshJwtTokens`.
class EndpointRefreshJwtTokensImpl extends _iacc.EndpointRefreshJwtTokens {
  EndpointRefreshJwtTokensImpl(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'refreshJwtTokens';

  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'refreshJwtTokens',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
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

  _ida.Future<void> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<void>(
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

/// User-scoped shopping cart management.
/// {@category Endpoint}
class EndpointCart extends _isc.EndpointRef {
  EndpointCart(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'cart';

  /// Returns the current cart with line items and totals.
  _ida.Future<_ixg62wox.CartView> getCart() =>
      caller.callServerEndpoint<_ixg62wox.CartView>(
        'cart',
        'getCart',
        {},
      );

  /// Adds [quantity] of [productId] to the cart, or increments the quantity if
  /// the product is already present. Returns the updated cart.
  _ida.Future<_ixg62wox.CartView> addItem({
    required int productId,
    required int quantity,
  }) => caller.callServerEndpoint<_ixg62wox.CartView>(
    'cart',
    'addItem',
    {
      'productId': productId,
      'quantity': quantity,
    },
  );

  /// Sets the quantity of the given line item; a quantity of `0` removes it.
  /// Returns the updated cart.
  _ida.Future<_ixg62wox.CartView> updateQuantity({
    required int cartItemId,
    required int quantity,
  }) => caller.callServerEndpoint<_ixg62wox.CartView>(
    'cart',
    'updateQuantity',
    {
      'cartItemId': cartItemId,
      'quantity': quantity,
    },
  );

  /// Removes a line item from the cart. Returns the updated cart.
  _ida.Future<_ixg62wox.CartView> removeItem(int cartItemId) =>
      caller.callServerEndpoint<_ixg62wox.CartView>(
        'cart',
        'removeItem',
        {'cartItemId': cartItemId},
      );

  /// Empties the cart. Returns the updated (empty) cart.
  _ida.Future<_ixg62wox.CartView> clear() =>
      caller.callServerEndpoint<_ixg62wox.CartView>(
        'cart',
        'clear',
        {},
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

/// Home feed: latest releases, top rated and latest cuackticias.
/// {@category Endpoint}
class EndpointHome extends _isc.EndpointRef {
  EndpointHome(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'home';

  /// Returns the 4 newest products, the 4 top rated and the 3 latest news
  /// articles.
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
  _ida.Future<_idcziw17.OrderDetail> create() =>
      caller.callServerEndpoint<_idcziw17.OrderDetail>(
        'order',
        'create',
        {},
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
    cuackAuth = EndpointCuackAuth(this);
    emailIdp = EndpointEmailIdp(this);
    googleIdp = EndpointGoogleIdp(this);
    cart = EndpointCart(this);
    catalog = EndpointCatalog(this);
    favorites = EndpointFavorites(this);
    greeting = EndpointGreeting(this);
    home = EndpointHome(this);
    order = EndpointOrder(this);
    profile = EndpointProfile(this);
    search = EndpointSearch(this);
    refreshJwtTokens = EndpointRefreshJwtTokensImpl(this);
    modules = Modules(this);
  }

  late final EndpointAdmin admin;

  late final EndpointCuackAuth cuackAuth;

  late final EndpointEmailIdp emailIdp;

  late final EndpointGoogleIdp googleIdp;

  late final EndpointCart cart;

  late final EndpointCatalog catalog;

  late final EndpointFavorites favorites;

  late final EndpointGreeting greeting;

  late final EndpointHome home;

  late final EndpointOrder order;

  late final EndpointProfile profile;

  late final EndpointSearch search;

  late final EndpointRefreshJwtTokensImpl refreshJwtTokens;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'admin': admin,
    'cuackAuth': cuackAuth,
    'emailIdp': emailIdp,
    'googleIdp': googleIdp,
    'cart': cart,
    'catalog': catalog,
    'favorites': favorites,
    'greeting': greeting,
    'home': home,
    'order': order,
    'profile': profile,
    'search': search,
    'refreshJwtTokens': refreshJwtTokens,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'auth': modules.auth,
  };
}
