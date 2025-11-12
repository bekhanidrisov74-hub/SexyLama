// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility that Flutter provides. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package.flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amtshilfe_app/main.dart';

void main() {
  testWidgets('App starts and shows language selection screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our app starts on the LanguageSelectionScreen.
    expect(find.text('Select Language'), findsOneWidget);
    expect(find.text('Choose your preferred language for the application.'), findsOneWidget);
  });
}
