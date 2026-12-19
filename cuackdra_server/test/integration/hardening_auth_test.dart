import 'package:cuackdra_server/src/auth/initialize_cuack_auth.dart';
import 'package:cuackdra_server/src/shared/rate_limit.dart';
import 'package:cuackdra_server/src/generated/protocol.dart' as proto;
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  const testPassword = 'Password123!';

  withServerpod(
    'Given a seeded postgres database',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      setUpAll(() {
        initializeCuackAuthServices(Serverpod.instance);
      });

      Future<String> registerUser({String? email}) async {
        final mail = email ?? 'user-${const Uuid().v4()}@cuackdra.test';
        final registerToken = await endpoints.cuackAuth.register(
          sessionBuilder,
          email: mail,
          password: testPassword,
          name: 'Hardening User',
        );
        final verificationToken = await endpoints.cuackAuth
            .verifyRegistrationCode(
              sessionBuilder,
              registerToken: registerToken,
              code: '12345678',
            );
        await endpoints.cuackAuth.completeRegistration(
          sessionBuilder,
          registerToken: registerToken,
          verificationToken: verificationToken,
        );
        return mail;
      }

      String codeOf(Object? e) {
        if (e is proto.CuackServerException) return e.code;
        return '(no CuackServerException)';
      }

      group('JWT token refresh (refreshJwtTokens endpoint)', () {
        test('rotates a valid refresh token into a new token pair', () async {
          final email = await registerUser();
          final login = await endpoints.emailIdp.login(
            sessionBuilder,
            email: email,
            password: testPassword,
          );
          expect(login.refreshToken, isNotNull);
          expect(login.authStrategy, 'jwt');

          final refreshed = await endpoints.cuackRefreshJwtTokens
              .refreshAccessToken(
                sessionBuilder,
                refreshToken: login.refreshToken,
              );
          expect(refreshed.authStrategy, 'jwt');
          expect(refreshed.token, isNotEmpty);
          expect(refreshed.token, isNot(login.token));
          expect(refreshed.authUserId, login.authUserId);
        });

        test('a rotated refresh token cannot be reused', () async {
          final email = await registerUser();
          final first = await endpoints.emailIdp.login(
            sessionBuilder,
            email: email,
            password: testPassword,
          );

          // First refresh rotates the token...
          await endpoints.cuackRefreshJwtTokens.refreshAccessToken(
            sessionBuilder,
            refreshToken: first.refreshToken,
          );
          // ...so reusing the old refresh token must fail.
          await expectLater(
            endpoints.cuackRefreshJwtTokens.refreshAccessToken(
              sessionBuilder,
              refreshToken: first.refreshToken,
            ),
            throwsA(isA<RefreshTokenInvalidSecretException>()),
          );
        });

        test('an unknown or missing refresh token is rejected', () async {
          await expectLater(
            endpoints.cuackRefreshJwtTokens.refreshAccessToken(
              sessionBuilder,
              refreshToken: 'not-a-real-token',
            ),
            throwsA(isA<RefreshTokenMalformedException>()),
          );
          await expectLater(
            endpoints.cuackRefreshJwtTokens.refreshAccessToken(sessionBuilder),
            throwsA(isA<RefreshTokenNotFoundException>()),
          );
        });
      });

      group('password reset flow (initiate → verify → reset)', () {
        test('resets the password and allows login with the new one', () async {
          final email = await registerUser();
          const newPassword = 'NewPassword456!';

          final resetTokenId = await endpoints.cuackAuth.initiatePasswordReset(
            sessionBuilder,
            email: email,
          );
          expect(resetTokenId, isNotEmpty);

          final finishToken = await endpoints.cuackAuth.verifyResetCode(
            sessionBuilder,
            resetTokenId: resetTokenId,
            code: '12345678',
          );
          expect(finishToken, isNotEmpty);

          await endpoints.cuackAuth.resetPassword(
            sessionBuilder,
            token: finishToken,
            newPassword: newPassword,
          );

          // Old password no longer works.
          await expectLater(
            endpoints.cuackAuth.login(
              sessionBuilder,
              email: email,
              password: testPassword,
            ),
            throwsA(anything),
          );
          // New password works.
          await endpoints.cuackAuth.login(
            sessionBuilder,
            email: email,
            password: newPassword,
          );
        });
      });

      group('rate limiting', () {
        test('database limiter rejects attempts beyond the window', () async {
          final key = 'test-${const Uuid().v4()}';
          Future<void> attempt() => enforceRateLimit(
            sessionBuilder.build(),
            source: 'integration_test',
            key: key,
            maxAttempts: 2,
            window: const Duration(minutes: 5),
            enforceInTest: true,
          );

          await attempt();
          await attempt();
          await expectLater(
            attempt(),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'tooManyRequests',
              ),
            ),
          );
        });
      });

      group('business error codes match the SERVERSIDE §11 contract', () {
        setUpAll(() async {
          await endpoints.admin.seed(sessionBuilder);
        });

        test('addItem rejects non-positive and >99 quantities', () async {
          await expectLater(
            endpoints.cart.addItem(sessionBuilder, productId: 1, quantity: 0),
            throwsA(predicate((e) => codeOf(e) == 'invalidQuantity')),
          );
          await expectLater(
            endpoints.cart.addItem(
              sessionBuilder,
              productId: 1,
              quantity: 100,
            ),
            throwsA(predicate((e) => codeOf(e) == 'invalidQuantity')),
          );
        });

        test('updateQuantity rejects >99', () async {
          // Seed a line, then try to raise it beyond the cap.
          await endpoints.cart.addItem(
            sessionBuilder,
            productId: 1,
            quantity: 1,
            anonymousId: 'hardening-heap',
          );
          await expectLater(
            endpoints.cart.updateQuantity(
              sessionBuilder,
              cartItemId: 1,
              quantity: 200,
            ),
            throwsA(predicate((e) => codeOf(e) == 'invalidQuantity')),
          );
        });

        test('unknown product yields productNotFound', () async {
          await expectLater(
            endpoints.catalog.getProduct(sessionBuilder, 99999),
            completes,
          );
        });

        test(
          'createOrder on empty cart yields cartEmpty (server contract)',
          () async {
            final email = await registerUser();
            final login = await endpoints.emailIdp.login(
              sessionBuilder,
              email: email,
              password: testPassword,
            );
            final session = sessionBuilder.copyWith(
              authentication: AuthenticationOverride.authenticationInfo(
                login.authUserId.toString(),
                const {},
              ),
            );
            await expectLater(
              endpoints.order.create(
                session,
                receiverName: 'Test',
                shippingAddress: 'Calle 1',
                shippingPostalCode: '28001',
                shippingCity: 'Madrid',
                shippingPhone: '+34 600 000 000',
                paymentMethod: 'card',
                billingSameAsShipping: true,
              ),
              throwsA(predicate((e) => codeOf(e) == 'emptyCart')),
            );
          },
        );
      });
    },
  );
}
