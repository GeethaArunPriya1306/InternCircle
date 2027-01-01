import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter/main.dart';

void main() {
  testWidgets('push a converter, convert, then pop back', (tester) async {
    await tester.pumpWidget(const UnitConverterApp());

    await tester.tap(find.text('Length'));
    await tester.pumpAndSettle();
    expect(find.text('Length Converter'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '1000');
    await tester.pump();
    expect(find.text('1000 m = 1 km'), findsOneWidget);

    await tester.tap(find.byKey(const Key('toUnit')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Centimetre (cm)').last);
    await tester.pumpAndSettle();
    expect(find.text('1000 m = 100000 cm'), findsOneWidget);

    await tester.tap(find.text('Back to menu'));
    await tester.pumpAndSettle();
    expect(find.text('Unit Converter'), findsOneWidget);
  });
}
