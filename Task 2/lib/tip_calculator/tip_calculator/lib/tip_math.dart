/// The calculation, kept apart from the UI so it is easy to read and test.
class TipResult {
  const TipResult({
    required this.tip,
    required this.total,
    required this.perPerson,
  });

  final double tip;
  final double total;
  final double perPerson;
}

TipResult calculateTip({
  required double bill,
  required double tipPercent,
  required int people,
}) {
  final tip = bill * tipPercent / 100;
  final total = bill + tip;
  return TipResult(tip: tip, total: total, perPerson: total / people);
}
