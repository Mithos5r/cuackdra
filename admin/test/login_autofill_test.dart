import 'package:cuackdra_admin/src/screens/login_screen.dart';
import 'package:cuackdra_client/cuackdra_client.dart' as cuackdra;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpLogin(WidgetTester tester) async {
    final client = cuackdra.Client('http://localhost:8080');
    await tester.pumpWidget(
      MaterialApp(home: LoginScreen(client: client)),
    );
    await tester.pump();
  }

  TextField fieldAt(WidgetTester tester, int index) {
    return tester.widget<TextField>(find.byType(TextField).at(index));
  }

  testWidgets('LoginScreen declara los hints de email y contraseña', (
    tester,
  ) async {
    await pumpLogin(tester);

    expect(fieldAt(tester, 0).autofillHints, [AutofillHints.username]);
    expect(fieldAt(tester, 1).autofillHints, [AutofillHints.password]);
  });

  testWidgets('LoginScreen agrupa los campos para Autofill', (tester) async {
    await pumpLogin(tester);

    final group = tester.widget<AutofillGroup>(find.byType(AutofillGroup));
    expect(group.onDisposeAction, AutofillContextAction.cancel);
  });

  testWidgets('LoginScreen envía con la acción del teclado', (tester) async {
    await pumpLogin(tester);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'admin@cuackdra.es');
    await tester.enterText(fields.at(1), 'cuackdra123');
    await tester.pump();

    final email = fieldAt(tester, 0);
    final password = fieldAt(tester, 1);
    expect(email.textInputAction, TextInputAction.next);
    expect(password.textInputAction, TextInputAction.done);
    expect(password.onSubmitted, isNotNull);
  });
}
