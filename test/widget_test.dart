import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('calculates and displays power costs', (tester) async {
    await tester.pumpWidget(const PowerCostApp());

    await tester.enterText(find.byType(TextField).at(0), '10');
    await tester.enterText(find.byType(TextField).at(1), '2');
    await tester.enterText(find.byType(TextField).at(2), '12');
    await tester.enterText(find.byType(TextField).at(3), '1000');
    await tester.ensureVisible(find.text('Calculate'));
    await tester.tap(find.text('Calculate'));
    await tester.pumpAndSettle();

    expect(find.text('\$20.00'), findsOneWidget);
    expect(find.text('\$36.00'), findsOneWidget);
    expect(find.text('\$14.40'), findsOneWidget);
    expect(find.text('Solar / UPS'), findsNWidgets(2));
    expect(find.text('You can save: \$21.60'), findsOneWidget);
  });
}
