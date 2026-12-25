import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tip_calculator/main.dart';

String textOf(WidgetTester tester, String key) =>
    tester.widget<Text>(find.byKey(Key(key))).data!;

void main() {
  testWidgets('updates results live, splits the bill and resets', (
    tester,
  ) async {
    await tester.pumpWidget(const TipCalculatorApp());

    await tester.enterText(find.byKey(const Key('billField')), '1000');
    await tester.pump();
    expect(textOf(tester, 'tip'), '₹100.00');
    expect(textOf(tester, 'total'), '₹1100.00');

    await tester.tap(find.byKey(const Key('plus')));
    await tester.pump();
    expect(textOf(tester, 'people'), '2');
    expect(textOf(tester, 'perPerson'), '₹550.00');

    await tester.tap(find.byKey(const Key('reset')));
    await tester.pump();
    expect(textOf(tester, 'perPerson'), '₹0.00');
    expect(textOf(tester, 'people'), '1');
  });
}
