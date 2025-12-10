import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:health_tracker/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: HealthTrackerApp()));

    // Verify that Splash Screen appears (checking for specific text or widget might be flaky without keys, but checking it builds is good enough for smoke test)
    // Since it's a splash screen, we might expect just to see it.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
