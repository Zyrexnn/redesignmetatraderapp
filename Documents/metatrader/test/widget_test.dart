// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:metatrader/main.dart';

void main() {
  testWidgets('QuotesScreen displays and has an app bar', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const QuotesApp());

    // Verify that the AppBar with title 'Quotes' is displayed.
    expect(find.text('Quotes'), findsOneWidget);

    // Verify that the menu and add icons are present in the app bar.
    expect(find.byIcon(Icons.menu), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
    expect(find.byIcon(Icons.edit), findsOneWidget);
  });
}