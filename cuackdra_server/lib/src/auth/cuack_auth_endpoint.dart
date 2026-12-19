import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart'
    show CuackServerException, PendingRegistration;
import '../shared/rate_limit.dart';

/// Wraps the Email IDP methods to provide a stable, Cuackdra-specific API for
/// registration, login, email verification, and password reset flows.
class CuackAuthEndpoint extends Endpoint {
  EmailIdp get _emailIdp => AuthServices.instance.emailIdp;

  // ---------------------------------------------------------------------------
  // Registration
  // ---------------------------------------------------------------------------

  static final Random _random = Random.secure();

  /// Genera un token opaco aleatorio (32 bytes, base64url) que el cliente
  /// conserva entre los pasos del registro. La contraseña nunca sale del
  /// servidor.
  String _newOpaqueToken() {
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  Future<PendingRegistration> _pendingByToken(
    Session session,
    String token,
  ) async {
    if (token.isEmpty || token.length > 128) {
      throw CuackServerException(code: 'invalidRegistrationToken');
    }
    final pending = await PendingRegistration.db.findFirstRow(
      session,
      where: (t) => t.token.equals(token),
    );
    if (pending == null) {
      throw CuackServerException(code: 'invalidRegistrationToken');
    }
    return pending;
  }

  /// Step 1: creates a pending account request and triggers the verification
  /// email. Returns an opaque token the client must keep for the next steps.
  /// The password is stored only server-side, never inside the token.
  Future<String> register(
    Session session, {
    required String email,
    required String password,
    required String name,
  }) async {
    await enforceRateLimit(
      session,
      source: 'auth_register',
      key: rateLimitClientKey(session),
      maxAttempts: 10,
      window: const Duration(hours: 1),
    );
    final cleanedEmail = email.trim();
    final cleanedName = name.trim();
    if (cleanedEmail.isEmpty ||
        cleanedEmail.length > 254 ||
        cleanedName.isEmpty ||
        cleanedName.length > 120) {
      throw CuackServerException(code: 'invalidRegistration');
    }
    final accountRequestId = await _emailIdp.startRegistration(
      session,
      email: cleanedEmail,
    );

    // Limpieza oportunista de solicitudes caducadas (>24h).
    await PendingRegistration.db.deleteWhere(
      session,
      where: (t) => t.createdAt < DateTime.now().subtract(const Duration(hours: 24)),
      noReturn: true,
    );

    final token = _newOpaqueToken();
    await PendingRegistration.db.insertRow(
      session,
      PendingRegistration(
        token: token,
        accountRequestId: accountRequestId,
        email: cleanedEmail,
        password: password,
        name: cleanedName,
        createdAt: DateTime.now(),
      ),
    );
    return token;
  }

  /// Step 2: verifies the email code. Returns a [registrationToken] the client
  /// must pass to [completeRegistration].
  Future<String> verifyRegistrationCode(
    Session session, {
    required String registerToken,
    required String code,
  }) async {
    final pending = await _pendingByToken(session, registerToken);
    return await _emailIdp.verifyRegistrationCode(
      session,
      accountRequestId: pending.accountRequestId,
      verificationCode: code.trim(),
    );
  }

  /// Step 3: completes the registration with the password stored server-side
  /// and the token returned by [verifyRegistrationCode].
  Future<void> completeRegistration(
    Session session, {
    required String registerToken,
    required String verificationToken,
  }) async {
    final pending = await _pendingByToken(session, registerToken);
    await _emailIdp.finishRegistration(
      session,
      registrationToken: verificationToken,
      password: pending.password,
    );
    await PendingRegistration.db.deleteRow(session, pending);
  }

  /// Reenvía el código de verificación para la solicitud [registerToken],
  /// creando una nueva account request en el Email IDP y manteniendo el token
  /// opaco del cliente.
  Future<void> resendRegistrationCode(
    Session session, {
    required String registerToken,
  }) async {
    await enforceRateLimit(
      session,
      source: 'auth_resend_code',
      key: rateLimitClientKey(session),
      maxAttempts: 5,
      window: const Duration(minutes: 15),
    );
    final pending = await _pendingByToken(session, registerToken);
    final accountRequestId = await _emailIdp.startRegistration(
      session,
      email: pending.email,
    );
    await PendingRegistration.db.updateRow(
      session,
      pending.copyWith(accountRequestId: accountRequestId, createdAt: DateTime.now()),
    );
  }

  // ---------------------------------------------------------------------------
  // Login
  // ---------------------------------------------------------------------------

  Future<AuthSuccess> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    return _emailIdp.login(session, email: email, password: password);
  }

  // ---------------------------------------------------------------------------
  // Password reset
  // ---------------------------------------------------------------------------

  /// Step 1: initiates password reset and sends the verification code email.
  Future<String> initiatePasswordReset(
    Session session, {
    required String email,
  }) async {
    final requestId = await _emailIdp.startPasswordReset(session, email: email);
    return requestId.toString();
  }

  /// Step 2: verifies the reset code. Returns a token for [resetPassword].
  Future<String> verifyResetCode(
    Session session, {
    required String resetTokenId,
    required String code,
  }) async {
    final passwordResetRequestId = UuidValue.fromString(resetTokenId);
    return await _emailIdp.verifyPasswordResetCode(
      session,
      passwordResetRequestId: passwordResetRequestId,
      verificationCode: code,
    );
  }

  /// Step 3: sets the new password with the token from [verifyResetCode].
  Future<void> resetPassword(
    Session session, {
    required String token,
    required String newPassword,
  }) async {
    await _emailIdp.finishPasswordReset(
      session,
      finishPasswordResetToken: token,
      newPassword: newPassword,
    );
  }

  // ---------------------------------------------------------------------------
  // Change password (logged in)
  // ---------------------------------------------------------------------------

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
  Future<void> changePassword(
    Session session, {
    required String currentPassword,
    required String newPassword,
  }) {
    return EmailIdpUtils.withReplacedServerEmailException(() async {
      final authenticated = session.authenticated!;
      final authUserId = authenticated.authUserId;
      final currentRefreshTokenId =
          UuidValue.withValidation(authenticated.authId);

      final account = await EmailAccount.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      // Sin cuenta email (Google only o invitado): no hay contraseña que
      // cambiar. Se reporta como credenciales inválidas para no filtrar info.
      if (account == null) {
        throw EmailAccountNotFoundException();
      }

      // Valida la contraseña actual (hash + rate-limit de intentos fallidos).
      await _emailIdp.utils.authentication.authenticate(
        session,
        email: account.email,
        password: currentPassword,
        transaction: null,
      );

      if (!_emailIdp.config.passwordValidationFunction(newPassword)) {
        throw EmailPasswordPolicyViolationException();
      }

      await DatabaseUtil.runInTransactionOrSavepoint(
        session.db,
        null,
        (transaction) async {
          final passwordHash = await _emailIdp.utils.hashUtil
              .createHashFromString(secret: newPassword);
          await EmailAccount.db.updateRow(
            session,
            account.copyWith(passwordHash: passwordHash),
            transaction: transaction,
          );

          // Revoca únicamente las OTRAS sesiones; la actual sigue viva.
          final tokens = await AuthServices.instance.tokenManager.listTokens(
            session,
            authUserId: authUserId,
            method: 'email',
            transaction: transaction,
          );
          for (final token in tokens) {
            if (token.tokenId != currentRefreshTokenId.toString()) {
              await AuthServices.instance.tokenManager.revokeToken(
                session,
                tokenId: token.tokenId,
                transaction: transaction,
              );
            }
          }
        },
      );
    });
  }
}
