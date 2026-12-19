import 'package:cuackdra_server/src/auth/initialize_cuack_auth.dart';
import 'package:cuackdra_server/src/generated/protocol.dart' as proto;
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  const testPassword = 'Password123!';

  withServerpod(
    'Given an empty postgres database',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      setUpAll(() {
        initializeCuackAuthServices(Serverpod.instance);
      });

      group('cuackAuth registration & login', () {
        test('register → verify → complete → login works', () async {
          final email = 'user-${const Uuid().v4()}@cuackdra.test';

          final registerToken = await endpoints.cuackAuth.register(
            sessionBuilder,
            email: email,
            password: testPassword,
            name: 'Test User',
          );
          expect(registerToken, isNotEmpty);

          final verificationToken = await endpoints.cuackAuth
              .verifyRegistrationCode(
                sessionBuilder,
                registerToken: registerToken,
                code: '12345678',
              );
          expect(verificationToken, isNotEmpty);

          await endpoints.cuackAuth.completeRegistration(
            sessionBuilder,
            registerToken: registerToken,
            verificationToken: verificationToken,
          );

          await endpoints.cuackAuth.login(
            sessionBuilder,
            email: email,
            password: testPassword,
          );
        });

        test('register token is opaque and resend keeps it valid', () async {
          final email = 'user-${const Uuid().v4()}@cuackdra.test';
          final registerToken = await endpoints.cuackAuth.register(
            sessionBuilder,
            email: email,
            password: testPassword,
            name: 'Opaque User',
          );
          expect(registerToken, isNotEmpty);
          expect(registerToken.contains(':'), isFalse);
          expect(registerToken.contains(testPassword), isFalse);
          expect(registerToken.contains('@'), isFalse);

          // La contraseña se guarda solo en el servidor.
          final pending = await proto.PendingRegistration.db.findFirstRow(
            sessionBuilder.build(),
            where: (t) => t.token.equals(registerToken),
          );
          expect(pending, isNotNull);
          expect(pending!.password, testPassword);

          await endpoints.cuackAuth.resendRegistrationCode(
            sessionBuilder,
            registerToken: registerToken,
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
          await endpoints.cuackAuth.login(
            sessionBuilder,
            email: email,
            password: testPassword,
          );
        });

        test('tampered register tokens fail cleanly', () async {
          await expectLater(
            endpoints.cuackAuth.verifyRegistrationCode(
              sessionBuilder,
              registerToken: 'not-a-real-token',
              code: '12345678',
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'invalidRegistrationToken',
              ),
            ),
          );
          await expectLater(
            endpoints.cuackAuth.completeRegistration(
              sessionBuilder,
              registerToken: 'a:b:c',
              verificationToken: 'whatever',
            ),
            throwsA(
              isA<proto.CuackServerException>().having(
                (e) => e.code,
                'code',
                'invalidRegistrationToken',
              ),
            ),
          );
        });

        test('login fails with wrong credentials', () async {
          final wrongPassword = await () async {
            try {
              await endpoints.cuackAuth.login(
                sessionBuilder,
                email: 'nobody-${const Uuid().v4()}@cuackdra.test',
                password: 'WrongPassword1',
              );
              return false;
            } on Exception {
              return true;
            }
          }();
          expect(wrongPassword, isTrue);
        });
      });

      group('favorites require auth and isolate per user', () {
        setUpAll(() async {
          await endpoints.admin.seed(sessionBuilder);
        });

        test('unauthenticated getIds throws', () async {
          await expectLater(
            endpoints.favorites.getIds(sessionBuilder),
            throwsA(anything),
          );
        });

        test('toggle adds and removes; users are isolated', () async {
          final setupSession = sessionBuilder.build();
          final create = const AuthUsers().create;

          final userA = await create(setupSession);
          final userB = await create(setupSession);

          final sessionA = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              userA.id.toString(),
              const {},
            ),
          );
          final sessionB = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              userB.id.toString(),
              const {},
            ),
          );

          // Product IDs exist after the seed (1..18).
          expect(await endpoints.favorites.setFavorite(sessionA, 5, true), isTrue);
          expect(await endpoints.favorites.setFavorite(sessionA, 7, true), isTrue);
          expect(
            await endpoints.favorites.getIds(sessionA),
            orderedEquals([5, 7]),
          );

          // User B starts empty and is unaffected by A.
          expect(await endpoints.favorites.getIds(sessionB), isEmpty);
          expect(await endpoints.favorites.setFavorite(sessionB, 7, true), isTrue);
          expect(
            await endpoints.favorites.getIds(sessionB),
            orderedEquals([7]),
          );

          // Removing a favorite keeps the rest.
          expect(await endpoints.favorites.setFavorite(sessionA, 5, false), isFalse);
          expect(
            await endpoints.favorites.getIds(sessionA),
            orderedEquals([7]),
          );

          // setFavorite is idempotent and keeps the requested state.
          expect(await endpoints.favorites.setFavorite(sessionA, 9, true), isTrue);
          expect(await endpoints.favorites.setFavorite(sessionA, 9, true), isTrue);
          expect(
            await endpoints.favorites.getIds(sessionA),
            orderedEquals([7, 9]),
          );
          expect(await endpoints.favorites.setFavorite(sessionA, 9, false), isFalse);
          expect(await endpoints.favorites.setFavorite(sessionA, 9, false), isFalse);
          expect(
            await endpoints.favorites.getIds(sessionA),
            orderedEquals([7]),
          );
        });
      });

      group('cuackAuth changePassword (logged in)', () {
        Future<(String, String)> createAccount(String email) async {
          final registerToken = await endpoints.cuackAuth.register(
            sessionBuilder,
            email: email,
            password: testPassword,
            name: 'Changer',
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
          return (registerToken, verificationToken);
        }

        TestSessionBuilder authSessionFor(AuthSuccess session) {
          return sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              session.authUserId.toString(),
              const {},
              authId: session.jwtRefreshTokenId.toString(),
            ),
          );
        }

        test('revokes other sessions and keeps the current one alive',
            () async {
          final email = 'changer-${const Uuid().v4()}@cuackdra.test';
          const newPassword = 'NewPassword456!';

          await createAccount(email);

          // Dos logins → dos refresh tokens en DB para el mismo usuario.
          final currentSession = await endpoints.cuackAuth.login(
            sessionBuilder,
            email: email,
            password: testPassword,
          );
          final otherSession = await endpoints.cuackAuth.login(
            sessionBuilder,
            email: email,
            password: testPassword,
          );
          final currentTokenId = currentSession.jwtRefreshTokenId;
          final otherTokenId = otherSession.jwtRefreshTokenId;
          expect(currentTokenId, isNot(equals(otherTokenId)));

          // La "sesión activa" que realiza el cambio lleva el authId de su
          // propio refresh token.
          await endpoints.cuackAuth.changePassword(
            authSessionFor(currentSession),
            currentPassword: testPassword,
            newPassword: newPassword,
          );

          // Solo sobrevive el refresh token de la sesión que hizo el cambio;
          // la otra sesión quedó revocada.
          final remaining = await RefreshToken.db.find(
            sessionBuilder.build(),
            where: (t) => t.authUserId.equals(currentSession.authUserId),
          );
          expect(
            remaining.map((t) => t.id.toString()).toSet(),
            equals({currentTokenId.toString()}),
          );

          // La contraseña anterior deja de funcionar; la nueva entra.
          await expectLater(
            endpoints.cuackAuth.login(
              sessionBuilder,
              email: email,
              password: testPassword,
            ),
            throwsA(anything),
          );
          final freshLogin = await endpoints.cuackAuth.login(
            sessionBuilder,
            email: email,
            password: newPassword,
          );
          expect(freshLogin.authUserId, currentSession.authUserId);
        });

        test('fails with the wrong current password', () async {
          final email = 'changer-${const Uuid().v4()}@cuackdra.test';
          await createAccount(email);

          final authSuccess = await endpoints.cuackAuth.login(
            sessionBuilder,
            email: email,
            password: testPassword,
          );

          await expectLater(
            endpoints.cuackAuth.changePassword(
              authSessionFor(authSuccess),
              currentPassword: 'WrongPassword1',
              newPassword: 'NewPassword456!',
            ),
            throwsA(isA<EmailAccountLoginException>()),
          );
        });
      });

      group('profile endpoint', () {
        test('unauthenticated get throws', () async {
          await expectLater(
            endpoints.profile.get(sessionBuilder),
            throwsA(anything),
          );
        });

        test('authenticated get returns default values', () async {
          final setupSession = sessionBuilder.build();
          final user = await const AuthUsers().create(setupSession);
          await AuthServices.instance.userProfiles.createUserProfile(
            setupSession,
            user.id,
            UserProfileData(
              email: 'profile-${const Uuid().v4()}@cuackdra.test',
              fullName: 'Profile Test',
              userName: 'profiletest',
            ),
          );
          final session = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              user.id.toString(),
              const {},
            ),
          );

          final profile = await endpoints.profile.get(session);
          expect(profile.user.level, 'G0');
          expect(profile.user.levelLabel, 'Patito Recién Nacido');
          expect(profile.user.ducksInHome, 0);
          expect(profile.user.cuacksClub, 0);
          expect(profile.user.ordersMade, 0);
          expect(profile.loyalty.cuacksAvailable, 0);
          expect(profile.loyalty.cuacksTarget, 600);
          expect(profile.activeOrderCount, 0);
          expect(profile.inTransitCount, 0);
          expect(profile.cartItemCount, 0);
          expect(profile.favoriteCount, 0);
        });
      });

      group('demo user seed', () {
        test(
          'seedDemoUser creates the demo account backed by the DB',
          () async {
            await endpoints.admin.seed(sessionBuilder);

            // Logging in with the invented credentials is possible.
            final login = await endpoints.emailIdp.login(
              sessionBuilder,
              email: 'duck@maspato.es',
              password: 'CuackDemo!2026',
            );
            final serverUser = await proto.ServerUser.db.findFirstRow(
              sessionBuilder.build(),
              where: (t) => t.authUserId.equals(login.authUserId),
            );
            expect(serverUser, isNotNull);
            expect(serverUser!.cuacksClub, 150);

            final session = sessionBuilder.copyWith(
              authentication: AuthenticationOverride.authenticationInfo(
                login.authUserId.toString(),
                const {},
              ),
            );
            final profile = await endpoints.profile.get(session);
            expect(profile.user.name, 'cuackdemo');
            expect(profile.user.cuacksClub, 150);
            expect(profile.user.ordersMade, 2);
            expect(profile.cartItemCount, 3);
            expect(profile.favoriteCount, 3);
            expect(profile.activeOrderCount, 1);
          },
        );
      });
    },
  );
}
