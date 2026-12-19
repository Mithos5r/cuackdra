import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations_delegates.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/otp_field.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/validated_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

Iterable<String>? hintsOf(WidgetTester tester, Finder finder) {
  final field = tester.widget<TextField>(finder);
  return field.autofillHints;
}

void main() {
  group('ValidatedField', () {
    Future<void> pumpField(
      WidgetTester tester, {
      required Iterable<String>? autofillHints,
      String label = 'Campo',
      ValueChanged<String>? onSubmitted,
      TextInputAction textInputAction = TextInputAction.next,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ValidatedField(
              controller: TextEditingController(),
              label: label,
              onChanged: (_) {},
              keyboardType: null,
              autofillHints: autofillHints,
              onSubmitted: onSubmitted,
              textInputAction: textInputAction,
            ),
          ),
        ),
      );
    }

    testWidgets('reenvía los hints de Autofill al TextField', (tester) async {
      await pumpField(
        tester,
        autofillHints: const [AutofillHints.email, AutofillHints.username],
      );

      expect(
        hintsOf(tester, find.byType(TextField)),
        [AutofillHints.email, AutofillHints.username],
      );
    });

    testWidgets('una lista vacía deja el campo fuera del Autofill', (
      tester,
    ) async {
      await pumpField(tester, autofillHints: const []);

      expect(hintsOf(tester, find.byType(TextField)), isEmpty);
    });

    testWidgets('sin hints no infiere nada', (tester) async {
      await pumpField(tester, autofillHints: null);

      expect(hintsOf(tester, find.byType(TextField)), isNull);
    });

    testWidgets('el teclado depende del campo, no del hint', (tester) async {
      await pumpField(
        tester,
        autofillHints: const [AutofillHints.newPassword],
      );

      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.keyboardType, TextInputType.text);
    });

    testWidgets('respeta el teclado explícito del campo', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ValidatedField(
              controller: TextEditingController(),
              label: 'Email',
              onChanged: (_) {},
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email, AutofillHints.username],
            ),
          ),
        ),
      );

      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.keyboardType, TextInputType.emailAddress);
    });

    testWidgets('onSubmitted se dispara al enviar con el teclado', (
      tester,
    ) async {
      String? submitted;
      await pumpField(
        tester,
        autofillHints: const [AutofillHints.password],
        textInputAction: TextInputAction.done,
        onSubmitted: (value) => submitted = value,
      );

      await tester.enterText(find.byType(TextField), 'cuackdra123');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(submitted, 'cuackdra123');
    });
  });

  group('OtpField', () {
    Future<void> pumpOtp(
      WidgetTester tester, {
      int length = 6,
      bool enableAutofill = true,
      ValueChanged<String>? onSubmitted,
      void Function(String code)? onChanged,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: OtpField(
              length: length,
              enableAutofill: enableAutofill,
              onChanged: onChanged ?? (_) {},
              onSubmitted: onSubmitted,
            ),
          ),
        ),
      );
    }

    testWidgets('solo la primera casilla lleva oneTimeCode', (tester) async {
      await pumpOtp(tester);

      final fields = find.byType(TextField);
      expect(
        hintsOf(tester, fields.at(0)),
        [AutofillHints.oneTimeCode],
      );
      for (var i = 1; i < 6; i++) {
        expect(hintsOf(tester, fields.at(i)), isNull);
      }
    });

    testWidgets('con enableAutofill false no hay hints en ninguna casilla', (
      tester,
    ) async {
      await pumpOtp(tester, enableAutofill: false);

      for (var i = 0; i < 6; i++) {
        expect(hintsOf(tester, find.byType(TextField).at(i)), isNull);
      }
    });

    testWidgets('la primera casilla admite el código completo', (tester) async {
      await pumpOtp(tester);

      final first = tester.widget<TextField>(find.byType(TextField).at(0));
      final second = tester.widget<TextField>(find.byType(TextField).at(1));
      expect(first.maxLength, 6);
      expect(second.maxLength, 1);
    });

    testWidgets('reparte el código completo entre las casillas', (
      tester,
    ) async {
      String? code;
      await pumpOtp(tester, onChanged: (value) => code = value);

      await tester.enterText(find.byType(TextField).at(0), '123456');
      await tester.pump();

      expect(code, '123456');
      for (var i = 0; i < 6; i++) {
        final field = tester.widget<TextField>(find.byType(TextField).at(i));
        expect(field.controller!.text, '123456'[i]);
      }
    });

    testWidgets('ignora dígitos sobrantes del Autofill', (tester) async {
      String? code;
      await pumpOtp(tester, onChanged: (value) => code = value);

      await tester.enterText(find.byType(TextField).at(0), '123456999');
      await tester.pump();

      expect(code, '123456');
    });

    testWidgets('la última casilla envía con la acción done', (tester) async {
      String? submitted;
      await pumpOtp(tester, onSubmitted: (value) => submitted = value);

      for (var i = 0; i < 5; i++) {
        expect(
          tester.widget<TextField>(find.byType(TextField).at(i)).onSubmitted,
          isNull,
        );
      }
      final last = tester.widget<TextField>(find.byType(TextField).at(5));
      expect(last.textInputAction, TextInputAction.done);
      expect(last.onSubmitted, isNotNull);

      last.onSubmitted!('123456');
      expect(submitted, '123456');
    });
  });
}
