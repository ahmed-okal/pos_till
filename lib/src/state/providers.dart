import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/menu_repository.dart';
import '../domain/cart.dart';
import '../domain/menu_item.dart';

/// The menu the till shows.
final menuProvider = Provider<List<MenuItem>>((ref) => seedMenu());

/// The order being built.
///
/// A notifier rather than a bare provider so every change goes through one
/// place, and a test can drive the cart without a widget tree.
final cartProvider = NotifierProvider<CartNotifier, Cart>(CartNotifier.new);

class CartNotifier extends Notifier<Cart> {
  @override
  Cart build() => const Cart();

  void add(MenuItem item) => state = state.add(item);

  void remove(MenuItem item) => state = state.remove(item);

  void clear() => state = state.clear();
}

/// Whether the till is showing the receipt.
final receiptVisibleProvider = StateProvider<bool>((ref) => false);
