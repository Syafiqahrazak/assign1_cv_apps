// This is a basic Flutter widget test for our Neon Resume app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Note: Ensure this import matches the name of your project in pubspec.yaml
import 'package:assign1_cv_apps/main.dart'; 

void main() {
  testWidgets('Neon Resume smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Changed to NeonResumeApp() to match the new class in main.dart
    await tester.pumpWidget(const NeonResumeApp());

    // Verify that the new profile name appears on the screen.
    // Note: We used a newline character \n in the main.dart for the name
    expect(find.text('AVERY\nDAVIS'), findsOneWidget);

    // Verify that the job title exists.
    expect(find.text('WEB DESIGNER'), findsOneWidget);

    // Verify that a piece of the education text rendered properly.
    expect(find.text('Borcelle University'), findsWidgets); // findsWidgets because it appears twice

    // Verify that the old 'Jane Doe' text is definitely gone.
    expect(find.text('Jane Doe'), findsNothing);

    // Verify that our new contact icons rendered successfully.
    expect(find.byIcon(Icons.phone), findsOneWidget);
    expect(find.byIcon(Icons.email), findsOneWidget);
    expect(find.byIcon(Icons.location_on), findsOneWidget);
  });
}