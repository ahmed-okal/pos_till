import 'package:flutter_test/flutter_test.dart';
import 'package:pos_till/src/domain/cart.dart';
import 'package:pos_till/src/domain/menu_item.dart';
import 'package:pos_till/src/domain/money.dart';
import 'package:pos_till/src/domain/receipt.dart';

const latte = MenuItem(
  id: 'latte',
  name: 'Latte',
  nameAr: 'لاتيه',
  price: Money(2500),
  category: 'Coffee',
);

void main() {
  group('Receipt', () {
    final receipt = Receipt(
      cart: const Cart().add(latte).add(latte),
      table: '4',
      tillNumber: '1',
      time: DateTime(2026, 12, 23, 0, 45),
    );

    test('never prints a line wider than the paper', () {
      for (final line in receipt.lines) {
        expect(line.runes.length <= receipt.columns, isTrue,
            reason: 'line is too wide: "$line"');
      }
    });

    test('shows the shop, the table and the time', () {
      expect(receipt.text, contains('كافيه النخيل'));
      expect(receipt.text, contains('CAFE EL NAKHEEL'));
      expect(receipt.text, contains('طاولة 4'));
      expect(receipt.text, contains('23/12/2026 00:45'));
    });

    test('shows the line, the VAT and the total', () {
      expect(receipt.text, contains('2 x لاتيه'));
      expect(receipt.text, contains('50.00'));
      expect(receipt.text, contains('7.00'));
      expect(receipt.text, contains('57.00'));
    });

    test('ends with the thanks line', () {
      expect(receipt.lines.last.trim(), 'شكراً لزيارتكم');
    });
  });
}
