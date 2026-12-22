import 'package:flutter_test/flutter_test.dart';
import 'package:pos_till/src/domain/cart.dart';
import 'package:pos_till/src/domain/menu_item.dart';
import 'package:pos_till/src/domain/money.dart';

const latte = MenuItem(
  id: 'latte',
  name: 'Latte',
  nameAr: 'لاتيه',
  price: Money(2500),
  category: 'Coffee',
);

const water = MenuItem(
  id: 'water',
  name: 'Water',
  nameAr: 'مياه',
  price: Money(500),
  category: 'Drinks',
);

void main() {
  group('Cart', () {
    test('starts empty', () {
      const cart = Cart();
      expect(cart.isEmpty, isTrue);
      expect(cart.itemCount, 0);
      expect(cart.total, Money.zero);
    });

    test('adds a line and counts quantities', () {
      final cart = const Cart().add(latte).add(latte).add(water);
      expect(cart.lines.length, 2);
      expect(cart.itemCount, 3);
      expect(cart.lines.first.quantity, 2);
    });

    test('charges VAT once, on the order', () {
      final cart = const Cart().add(latte).add(latte).add(water);
      expect(cart.subtotal.format(), '55.00');
      expect(cart.vat.format(), '7.70');
      expect(cart.total.format(), '62.70');
    });

    test('rounds the VAT to the nearest piastre', () {
      expect(const Cart().add(water).vat.format(), '0.70');
      final odd = const Cart(vatRate: 0.14).add(
        const MenuItem(
            id: 'x', name: 'x', nameAr: 'x', price: Money(5), category: 'x'),
      );
      expect(odd.vat.format(), '0.01');
    });

    test('removes one at a time and drops the empty line', () {
      final cart = const Cart().add(latte).add(latte).remove(latte);
      expect(cart.lines.single.quantity, 1);
      expect(cart.remove(latte).isEmpty, isTrue);
    });

    test('ignores removing something that is not there', () {
      final cart = const Cart().add(latte);
      expect(cart.remove(water).lines.length, 1);
    });

    test('is immutable: the old cart is untouched', () {
      const empty = Cart();
      final filled = empty.add(latte);
      expect(empty.isEmpty, isTrue);
      expect(filled.isEmpty, isFalse);
    });

    test('answers the change question', () {
      final cart = const Cart().add(latte).add(water);
      expect(cart.total.format(), '34.20');
      expect(cart.changeFor(const Money(5000)).format(), '15.80');
      expect(cart.isCoveredBy(const Money(3000)), isFalse);
      expect(cart.isCoveredBy(const Money(3420)), isTrue);
    });

    test('clearing keeps the tax rate', () {
      final cart = const Cart(vatRate: 0.1).add(latte).clear();
      expect(cart.isEmpty, isTrue);
      expect(cart.vatRate, 0.1);
    });
  });
}
