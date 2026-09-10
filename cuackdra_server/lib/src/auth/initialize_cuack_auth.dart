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
        registrationVerificationCodeGenerator:
            pod.runMode == 'test'
                ? () => '123456'
                : defaultVerificationCodeGenerator,
        passwordResetVerificationCodeGenerator:
            pod.runMode == 'test'
                ? () => '123456'
                : defaultVerificationCodeGenerator,
      ),
      GoogleIdpConfigFromPasswords(),
    ],
    userProfileConfig: UserProfileConfig(
      onAfterUserProfileCreated: (session, userProfile, {required transaction}) async {
        await AuthServices.instance.userProfiles.setDefaultUserImage(
          session,
          userProfile.authUserId,
          transaction: transaction,
        );
      },
    ),
  );
}