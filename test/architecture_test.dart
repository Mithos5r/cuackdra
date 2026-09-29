import 'package:flutter_test/flutter_test.dart';

import '../tool/check_presentation_structure.dart';

void main() {
  test('la estructura de presentación cumple las convenciones', () {
    final violations = checkPresentationStructure();
    expect(
      violations,
      isEmpty,
      reason: 'Incumplimientos de convenciones:\n${violations.join('\n')}',
    );
  });
}
