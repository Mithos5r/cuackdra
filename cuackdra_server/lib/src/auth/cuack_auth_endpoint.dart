import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

/// Wraps the Email IDP methods to provide a stable, Cuackdra-specific API for
/// registration, login, email verification, and password reset flows.
class CuackAuthEndpoint extends Endpoint {
  EmailIdp get _emailIdp => AuthServices.instance.emailIdp;

  // ---------------------------------------------------------------------------
  // Registration
  // ---------------------------------------------------------------------------

  /// Step 1: creates a pending account request and triggers the verification
  /// email. Returns an opaque token the client must keep for the next steps.
  Future<String> register(
    Session session, {
    required String email,
    required String password,
    required String name,
  }) async {
    final accountRequestId = await _emailIdp.startRegistration(
      session,
      email: email,
    );
    // Encode accountRequestId + password so the client can pass them back.
    // NOTE: the password travels encoded (not encrypted). In production use a
    // secure server-side store or an intermediary transaction.
    return '$accountRequestId:$password';
  }

  /// Step 2: verifies the email code. Returns a [registrationToken] the client
  /// must pass to [completeRegistration].
  Future<String> verifyRegistrationCode(
    Session session, {
    required String registerToken,
    required String code,
  }) async {
    final parts = registerToken.split(':');
    final accountRequestId = UuidValue.fromString(parts[0]);
    return await _emailIdp.verifyRegistrationCode(
      session,
      accountRequestId: accountRequestId,
      verificationCode: code,
    );
  }

  /// Step 3: completes the registration with the password and the token
  /// returned by [verifyRegistrationCode].
  Future<void> completeRegistration(
    Session session, {
    required String registerToken,
    required String verificationToken,
  }) async {
    final parts = registerToken.split(':');
    final password = parts[1];
    await _emailIdp.finishRegistration(
      session,
      registrationToken: verificationToken,
      password: password,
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
