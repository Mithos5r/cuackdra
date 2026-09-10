import 'package:cuackdra_server/src/auth/initialize_cuack_auth.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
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
                code: '123456',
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
          expect(await endpoints.favorites.toggle(sessionA, 5), isTrue);
          expect(await endpoints.favorites.toggle(sessionA, 7), isTrue);
          expect(
            await endpoints.favorites.getIds(sessionA),
            orderedEquals([5, 7]),
          );

          // User B starts empty and is unaffected by A.
          expect(await endpoints.favorites.getIds(sessionB), isEmpty);
          expect(await endpoints.favorites.toggle(sessionB, 7), isTrue);
          expect(
            await endpoints.favorites.getIds(sessionB),
            orderedEquals([7]),
          );

          // Toggling off removes the favorite.
          expect(await endpoints.favorites.toggle(sessionA, 5), isFalse);
          expect(
            await endpoints.favorites.getIds(sessionA),
            orderedEquals([7]),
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
    },
  );
}
