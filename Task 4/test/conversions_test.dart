import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter/conversions.dart';

void main() {
  void check(UnitCategory c, double value, String from, String to, double expected) {
    expect(
      convert(value, c.unit(from), c.unit(to)),
      closeTo(expected, 1e-6),
      reason: '$value $from to $to',
    );
  }

  test('length', () {
    check(length, 1, 'km', 'm', 1000);
    check(length, 1, 'mi', 'km', 1.609344);
    check(length, 1, 'ft', 'in', 12);
    check(length, 250, 'cm', 'm', 2.5);
  });

  test('weight', () {
    check(weight, 1, 'kg', 'g', 1000);
    check(weight, 1, 'lb', 'oz', 16);
    check(weight, 2, 't', 'kg', 2000);
  });

  test('temperature', () {
    check(temperature, 100, '°C', '°F', 212);
    check(temperature, 32, '°F', '°C', 0);
    check(temperature, -40, '°C', '°F', -40);
    check(temperature, 0, '°C', 'K', 273.15);
    check(temperature, 273.15, 'K', '°F', 32);
  });

  test('every unit survives a round trip', () {
    for (final c in [length, weight, temperature]) {
      for (final a in c.units) {
        for (final b in c.units) {
          expect(convert(convert(5, a, b), b, a), closeTo(5, 1e-6));
        }
      }
    }
  });

  test('number formatting', () {
    expect(formatNumber(1000), '1000');
    expect(formatNumber(2.5), '2.5');
    expect(formatNumber(0), '0');
    expect(formatNumber(100000000), '1e+8');
  });
}
