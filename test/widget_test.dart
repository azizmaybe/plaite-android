// This is a basic Flutter widget test.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plaite/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PlaiteApp());
    // Just verify the app builds without crashing
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
