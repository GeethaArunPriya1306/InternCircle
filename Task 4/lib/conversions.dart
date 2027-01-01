/// Pure conversion logic (no Flutter imports), so it is easy to test.
///
/// Every unit knows how to convert to and from its category's base unit:
/// metre for length, kilogram for weight, Celsius for temperature.
class Unit {
  const Unit(this.name, this.symbol, this.toBase, this.fromBase);

  final String name;
  final String symbol;
  final double Function(double) toBase;
  final double Function(double) fromBase;
}

/// A unit that differs from the base unit only by a multiplier.
Unit _scaled(String name, String symbol, double factor) =>
    Unit(name, symbol, (v) => v * factor, (v) => v / factor);

class UnitCategory {
  const UnitCategory(this.title, this.units);

  final String title;
  final List<Unit> units;

  Unit unit(String symbol) => units.firstWhere((u) => u.symbol == symbol);
}

final length = UnitCategory('Length', [
  _scaled('Metre', 'm', 1),
  _scaled('Kilometre', 'km', 1000),
  _scaled('Centimetre', 'cm', 0.01),
  _scaled('Millimetre', 'mm', 0.001),
  _scaled('Mile', 'mi', 1609.344),
  _scaled('Foot', 'ft', 0.3048),
  _scaled('Inch', 'in', 0.0254),
]);

final weight = UnitCategory('Weight', [
  _scaled('Kilogram', 'kg', 1),
  _scaled('Gram', 'g', 0.001),
  _scaled('Milligram', 'mg', 0.000001),
  _scaled('Tonne', 't', 1000),
  _scaled('Pound', 'lb', 0.45359237),
  _scaled('Ounce', 'oz', 0.028349523125),
]);

final temperature = UnitCategory('Temperature', [
  Unit('Celsius', '°C', (v) => v, (v) => v),
  Unit('Fahrenheit', '°F', (v) => (v - 32) * 5 / 9, (v) => v * 9 / 5 + 32),
  Unit('Kelvin', 'K', (v) => v - 273.15, (v) => v + 273.15),
]);

double convert(double value, Unit from, Unit to) =>
    from == to ? value : to.fromBase(from.toBase(value));

/// Up to 8 significant digits, without trailing zeros.
String formatNumber(double value) {
  if (value == 0) return '0';
  final parts = value.toStringAsPrecision(8).split('e');
  var number = parts[0];
  if (number.contains('.')) {
    number = number
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }
  return parts.length == 2 ? '${number}e${parts[1]}' : number;
}
