import 'package:flutter_test/flutter_test.dart';
import 'package:cuackdra_ecommerce/data/repositories/mock_repository.dart';
import 'package:cuackdra_ecommerce/presentation/profile/riverpod/reset_password_provider.dart';

void main() {
  group('MockAppRepository login', () {
    test(
      'login con credenciales válidas autentica y precarga favoritos',
      () async {
        final repo = MockAppRepository();
        expect(repo.isAuthenticated, isFalse);

        final ok = await repo.login('socio@cuackdra.test', 'cuackdra123');
        expect(ok, isTrue);
        expect(repo.isAuthenticated, isTrue);

        final profile = await repo.getProfile();
        expect(profile.wishlistCount, 2);
        expect(profile.cartItems, 2);
      },
    );

    test('login con credenciales inválidas devuelve false', () async {
      final repo = MockAppRepository();
      expect(await repo.login('socio@cuackdra.test', 'incorrecta'), isFalse);
      expect(repo.isAuthenticated, isFalse);
      expect(await repo.login('nadie@cuackdra.test', 'cuackdra123'), isFalse);
    });
  });

  group('MockAppRepository registro', () {
    test(
      'registro completo verifica con código 12345678 y autentica',
      () async {
        final repo = MockAppRepository();
        final token = await repo.register(
          email: 'nuevo@cuackdra.test',
          password: 'pass123',
          name: 'Nuevo',
        );
        expect(token, isNotEmpty);

        expect(
          () => repo.finishRegistration(registerToken: token, code: '00000000'),
          throwsStateError,
        );
        expect(repo.isAuthenticated, isFalse);

        final done = await repo.finishRegistration(
          registerToken: token,
          code: '12345678',
        );
        expect(done, isTrue);
        expect(repo.isAuthenticated, isTrue);
      },
    );

    test('registro con email duplicado falla', () async {
      final repo = MockAppRepository();
      expect(
        () => repo.register(
          email: 'socio@cuackdra.test',
          password: 'pass123',
          name: 'Duplicado',
        ),
        throwsStateError,
      );
    });
  });

  group('ResetPasswordNotifier en modo mock', () {
    test('flujo completo: request -> verify -> done', () async {
      final repo = MockAppRepository();
      final notifier = ResetPasswordNotifier(repo);

      await notifier.requestReset('socio@cuackdra.test');
      expect(notifier.state.step, ResetStep.verify);
      expect(notifier.state.resetTokenId, isNotNull);
      expect(notifier.state.error, isNull);

      await notifier.verifyAndReset(code: '12345678', newPassword: 'nueva123');
      expect(notifier.state.step, ResetStep.done);
      expect(notifier.state.loading, isFalse);
      expect(notifier.state.error, isNull);
    });

    test('código incorrecto mantiene el paso verify y muestra error', () async {
      final repo = MockAppRepository();
      final notifier = ResetPasswordNotifier(repo);

      await notifier.requestReset('socio@cuackdra.test');
      await notifier.verifyAndReset(code: '00000000', newPassword: 'nueva123');

      expect(notifier.state.step, ResetStep.verify);
      expect(notifier.state.error, isA<StateError>());

      notifier.clearError();
      expect(notifier.state.error, isNull);
    });

    test('email no registrado deja el estado en request con error', () async {
      final repo = MockAppRepository();
      final notifier = ResetPasswordNotifier(repo);

      await notifier.requestReset('fantasma@cuackdra.test');
      expect(notifier.state.step, ResetStep.request);
      expect(notifier.state.error, isA<StateError>());
    });

    test('verify sin token previo no cambia el estado', () async {
      final repo = MockAppRepository();
      final notifier = ResetPasswordNotifier(repo);

      await notifier.verifyAndReset(code: '12345678', newPassword: 'nueva123');
      expect(notifier.state.step, ResetStep.request);
    });
  });
}
