import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('BookNest splash screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const BookNestApp());

    expect(find.text('BookNest'), findsOneWidget);
    expect(find.text('Checking user status...'), findsOneWidget);
  });
}
