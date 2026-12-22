import 'package:flutter_test/flutter_test.dart';
import 'package:pos_till/src/domain/money.dart';

void main() {
  group('Money', () {
    test('formats piastres as pounds and piastres', () {
      expect(const Money(2500).format(), '25.00');
      expect(const Money(500).format(), '5.00');
      expect(const Money(5).format(), '0.05');
      expect(const Money(0).format(), '0.00');
    });

    test('builds from whole pounds', () {
      expect(Money.pounds(43).minorUnits, 4300);
      expect(Money.pounds(43.5).minorUnits, 4350);
    });

    test('adds, subtracts and multiplies without drifting', () {
      const ten = Money(1000);
      expect((ten + ten + ten).format(), '30.00');
      expect((ten * 3).format(), '30.00');
      expect((ten - const Money(250)).format(), '7.50');
    });

    test('compares by value', () {
      expect(const Money(100), const Money(100));
      expect(const Money(100) > const Money(99), isTrue);
      expect(const Money(100) >= const Money(100), isTrue);
      expect(const Money(99) < const Money(100), isTrue);
    });

    test('keeps the sign of a negative amount', () {
      expect(const Money(-250).format(), '-2.50');
    });
  });
}
