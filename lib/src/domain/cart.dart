import 'menu_item.dart';
import 'money.dart';

/// One line of the cart: a menu item and how many of it.
class CartLine {
  const CartLine({required this.item, required this.quantity});

  final MenuItem item;
  final int quantity;

  Money get total => item.price * quantity;

  CartLine withQuantity(int quantity) =>
      CartLine(item: item, quantity: quantity);
}

/// The order being built at the till.
///
/// Immutable: every change returns a new cart, which is what lets the UI
/// rebuild from a single value and the tests compare two carts directly.
class Cart {
  const Cart({this.lines = const [], this.vatRate = defaultVatRate});

  /// Egypt's standard VAT rate, as a fraction.
  static const double defaultVatRate = 0.14;

  final List<CartLine> lines;
  final double vatRate;

  bool get isEmpty => lines.isEmpty;

  /// How many items are in the cart, counting quantities.
  int get itemCount => lines.fold(0, (sum, line) => sum + line.quantity);

  Money get subtotal =>
      lines.fold(Money.zero, (sum, line) => sum + line.total);

  /// VAT, rounded to the nearest piastre once, on the whole order.
  Money get vat => Money((subtotal.minorUnits * vatRate).round());

  Money get total => subtotal + vat;

  /// Adds one of [item], or increases its line if it is already in the cart.
  Cart add(MenuItem item) {
    final index = lines.indexWhere((line) => line.item.id == item.id);
    if (index == -1) {
      return Cart(
        lines: [...lines, CartLine(item: item, quantity: 1)],
        vatRate: vatRate,
      );
    }
    final updated = [...lines];
    updated[index] = updated[index].withQuantity(updated[index].quantity + 1);
    return Cart(lines: updated, vatRate: vatRate);
  }

  /// Removes one of [item]; drops the line when the last one goes.
  Cart remove(MenuItem item) {
    final index = lines.indexWhere((line) => line.item.id == item.id);
    if (index == -1) return this;
    final line = lines[index];
    final updated = [...lines];
    if (line.quantity <= 1) {
      updated.removeAt(index);
    } else {
      updated[index] = line.withQuantity(line.quantity - 1);
    }
    return Cart(lines: updated, vatRate: vatRate);
  }

  /// Empties the cart, keeping the tax rate.
  Cart clear() => Cart(vatRate: vatRate);

  /// The cash paid and the change owed, for a payment in [paid].
  Money changeFor(Money paid) => paid - total;

  /// Whether [paid] covers the order.
  bool isCoveredBy(Money paid) => paid >= total;
}
