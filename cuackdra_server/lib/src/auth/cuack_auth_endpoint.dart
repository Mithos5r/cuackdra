import 'package:serverpod/server.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:uuid/uuid.dart';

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

  Future<void> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    await _emailIdp.login(session, email: email, password: password);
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
}
