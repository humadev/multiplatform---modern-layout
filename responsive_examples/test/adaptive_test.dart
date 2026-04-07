import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_examples/examples/adaptive_dashboard_example.dart';

void main() {
  testWidgets('Adaptive dashboard renders', (WidgetTester tester) async {
    // Set screen size to desktop width to test Row layout
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.iOS),
        home: const AdaptiveDashboardExample(),
      ),
    );
  });
}
