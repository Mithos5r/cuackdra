import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

void _sendRegistrationVerificationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  if (session.server.runMode == 'production') {
    // SEC-08: nunca escribir códigos de verificación en los logs de producción.
    // Falta integrar el envío real por email (SMTP2GO); hasta entonces este
    // aviso deja constancia sin filtrar el código.
    session.log(
      '[Cuackdra][Mailbox] Envío de email no configurado (registro).',
    );
    return;
  }
  session.log(
    '[Cuackdra][Mailbox] Código de registro para $email: $verificationCode',
  );
}

void _sendPasswordResetVerificationCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  if (session.server.runMode == 'production') {
    session.log(
      '[Cuackdra][Mailbox] Envío de email no configurado (reset).',
    );
    return;
  }
  session.log(
    '[Cuackdra][Mailbox] Código de reset para $email: $verificationCode',
  );
}

/// Single source of truth for the Cuackdra auth services (Email IDP + Google
/// IDP + JWT tokens). Shared by the server bootstrap and the integration tests
/// so both run with the exact same configuration.
void initializeCuackAuthServices(Serverpod pod) {
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: _sendRegistrationVerificationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetVerificationCode,
        // Fixed, known codes while running integration tests.
        registrationVerificationCodeGenerator: pod.runMode == 'test'
            ? () => '12345678'
            : defaultVerificationCodeGenerator,
        passwordResetVerificationCodeGenerator: pod.runMode == 'test'
            ? () => '12345678'
            : defaultVerificationCodeGenerator,
      ),
      GoogleIdpConfigFromPasswords(),
    ],
    userProfileConfig: UserProfileConfig(
      onAfterUserProfileCreated:
          (session, userProfile, {required transaction}) async {
            await AuthServices.instance.userProfiles.setDefaultUserImage(
              session,
              userProfile.authUserId,
              transaction: transaction,
            );
          },
    ),
  );
}
