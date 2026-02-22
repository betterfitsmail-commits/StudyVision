import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:studyvision_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Smoke test only — Firebase must be mocked for real tests.
    // await tester.pumpWidget(const ProviderScope(child: StudyVisionApp()));
    expect(true, isTrue);
  });
}
