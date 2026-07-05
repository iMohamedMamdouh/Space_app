// Basic smoke test for the Space App login screen.

import 'package:flutter_test/flutter_test.dart';

import 'package:space_app/main.dart';

void main() {
  testWidgets('Login screen shows hero title and Explore button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SpaceApp());

    // The hero title and the Explore call-to-action are present.
    expect(find.text('Explore\nThe\nUniverse'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
  });
}
