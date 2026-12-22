// A demo entrypoint for screenshots and for anyone who opens the web build
// without a menu in front of them: the same app, with an order already on the
// till.
//
//   flutter run -t lib/main_demo.dart
//   flutter build web -t lib/main_demo.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'src/app.dart';
import 'src/data/menu_repository.dart';
import 'src/domain/cart.dart';
import 'src/state/providers.dart';

class DemoCart extends CartNotifier {
  @override
  Cart build() {
    final menu = seedMenu();
    var cart = const Cart();
    cart = cart.add(menu[0]).add(menu[0]).add(menu[4]).add(menu[6]);
    return cart;
  }
}

void main() {
  runApp(
    ProviderScope(
      overrides: [cartProvider.overrideWith(DemoCart.new)],
      child: const TillApp(),
    ),
  );
}
