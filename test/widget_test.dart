import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:cuackdra_ecommerce/main.dart';

void main() {
  testWidgets('Cuackdra app renders', (WidgetTester tester) async {
    GoogleFonts.config.allowRuntimeFetching = false;

    await tester.pumpWidget(const CuackdraApp());
    await tester.pump();

    expect(find.byType(CuackdraApp), findsOneWidget);
  });
}
