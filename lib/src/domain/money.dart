/// An amount of money in the smallest unit of the currency.
///
/// Receipts are a bad place for floating point: 0.1 + 0.2 is not 0.3, and a
/// till that rounds a line of a receipt differently from its total is a till
/// the accountant argues with. Everything here is an integer number of
/// piastres, and formatting happens once, at the end.
class Money implements Comparable<Money> {
  const Money(this.minorUnits);

  /// Builds money from a whole number of pounds, for seed data and tests.
  factory Money.pounds(num pounds) => Money((pounds * 100).round());

  static const Money zero = Money(0);

  /// The amount in piastres (EGP has 100 of them in a pound).
  final int minorUnits;

  Money operator +(Money other) => Money(minorUnits + other.minorUnits);
  Money operator -(Money other) => Money(minorUnits - other.minorUnits);
  Money operator *(int quantity) => Money(minorUnits * quantity);

  bool operator >(Money other) => minorUnits > other.minorUnits;
  bool operator <(Money other) => minorUnits < other.minorUnits;
  bool operator >=(Money other) => minorUnits >= other.minorUnits;
  bool operator <=(Money other) => minorUnits <= other.minorUnits;

  @override
  bool operator ==(Object other) =>
      other is Money && other.minorUnits == minorUnits;

  @override
  int get hashCode => minorUnits.hashCode;

  @override
  int compareTo(Money other) => minorUnits.compareTo(other.minorUnits);

  /// The amount with two decimals and no currency symbol: `43.00`.
  String format({String decimalSeparator = '.'}) {
    final negative = minorUnits < 0;
    final absolute = minorUnits.abs();
    final pounds = absolute ~/ 100;
    final piastres = (absolute % 100).toString().padLeft(2, '0');
    return '${negative ? '-' : ''}$pounds$decimalSeparator$piastres';
  }

  @override
  String toString() => format();
}
