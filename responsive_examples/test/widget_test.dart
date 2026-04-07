import 'package:flutter_test/flutter_test.dart';

import 'package:responsive_examples/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ResponsiveExamplesApp());

    // Verify that the title is present.
    expect(find.text('Responsive Examples'), findsOneWidget);
  });
}
