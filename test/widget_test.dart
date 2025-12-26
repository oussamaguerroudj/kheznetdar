import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Basic test', () {
    expect(1 + 1, equals(2));
  });

  testWidgets('Widget test', (WidgetTester tester) async {
    // Just verify that the test framework works
    expect(find.text('test'), findsNothing);
  });
}
