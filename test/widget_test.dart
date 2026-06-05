import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magicnumberflutter/app.dart';

void main() {
  testWidgets('MagicNumber app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    // The initial message should be visible
    expect(find.textContaining('Adivina'), findsOneWidget);
    // Lives: 6 heart icons
    expect(find.byIcon(Icons.favorite_rounded), findsNWidgets(6));
  });
}
