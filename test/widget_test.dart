import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// FIX: Change this line to import the main file directly from its relative path.
import 'package:cortex_v3/main.dart'; 

void main() {
  testWidgets('Verify app title and initial state', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our title is correct.
    expect(find.text('CorteX Summarizer'), findsOneWidget);
    
    // Verify initial state of the text field hint.
    expect(find.text('Paste T&C text here or Share text from another app...'), findsOneWidget);

    // Verify that the summarize button is visible.
    expect(find.text('Summarize T&C'), findsOneWidget);
  });

  // You can add more detailed tests here if you wish,
  // such as simulating pasting text and checking for the loading indicator.
}
