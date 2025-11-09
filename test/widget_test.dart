import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:module_12_assignment/main.dart';

void main() {
  testWidgets('Calculator app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(const CalculatorApp());

    // Verify that the app title is present
    expect(find.text('Flutter Calculator'), findsOneWidget);

    // Verify that basic calculator buttons are present
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
    expect(find.text('6'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    expect(find.text('+'), findsOneWidget);
    expect(find.text('-'), findsOneWidget);
    expect(find.text('×'), findsOneWidget);
    expect(find.text('÷'), findsOneWidget);
    expect(find.text('='), findsOneWidget);
    expect(find.text('AC'), findsOneWidget);
  });

  testWidgets('Calculator basic operation test', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    // Test basic addition: 2 + 2 = 4
    await tester.tap(find.text('2'));
    await tester.pump();
    await tester.tap(find.text('+'));
    await tester.pump();
    await tester.tap(find.text('2'));
    await tester.pump();
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('4'), findsOneWidget);

    // Test clear function
    await tester.tap(find.text('AC'));
    await tester.pump();
    expect(find.text('4'), findsNothing);
  });

  testWidgets('Theme switching test', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    // Initially in light mode
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);
    expect(find.byIcon(Icons.light_mode), findsNothing);

    // Switch to dark mode
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pump();

    // Now in dark mode
    expect(find.byIcon(Icons.light_mode), findsOneWidget);
    expect(find.byIcon(Icons.dark_mode), findsNothing);
  });
}
