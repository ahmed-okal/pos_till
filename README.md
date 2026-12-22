# pos_till

A point-of-sale till in Flutter: tap the menu, the order builds on the right,
and charging shows the receipt exactly as a 32-column thermal printer prints it.

![The till with an order](doc/till.png)

This is a sample app: it runs against a fixed menu and prints to a dialog
instead of a printer. What it demonstrates is the part that is the same in a
real till: the money arithmetic, the layout of the receipt, and the way state
moves through the app.

## Run it

```bash
flutter pub get
flutter run -d chrome            # the till, empty
flutter run -d chrome -t lib/main_demo.dart   # the same app with an order on it
```

## Test it

```bash
flutter analyze
flutter test
```

20 tests: money, cart arithmetic, receipt layout, and two widget tests that tap
a menu item and charge an order.

## How it is put together

The app is split so that the parts with rules in them can be tested without a
widget tree, and the widgets are left with layout only.

```
lib/src/domain/      money, menu item, cart, receipt - pure Dart, no Flutter
lib/src/data/        the menu: where the items come from
lib/src/state/       Riverpod providers and the cart notifier
lib/src/ui/          theme, the till screen, the cart panel, the receipt dialog
lib/main.dart        the real entrypoint
lib/main_demo.dart   the same app with an order already on the till
```

**Domain, not widgets.** `Cart` is an immutable value: `add` and `remove`
return a new cart, so the UI rebuilds from one value and a test compares two
carts directly. `Money` is an integer number of piastres, never a double,
because a till that rounds a line differently from its total is a till the
accountant argues with.

**One place for the rules.** VAT is 14% and it is charged once, on the order,
rounded to the nearest piastre: `Money((subtotal.minorUnits * vatRate).round())`.
That is one line in `Cart`, and `cart_test.dart` pins it, including the case
where rounding matters.

**The receipt is data.** `Receipt` takes a cart and produces `List<String>` at a
given column count, so the layout can be tested without a printer, and the
dialog that shows it is the same text a printer would receive.

**State.** `cartProvider` is a `NotifierProvider<CartNotifier, Cart>`: every
change goes through one object, which is also what `main_demo.dart` overrides
to start with an order.

## What a real till would add

The seams are here for them: `menu_repository.dart` is the only place that knows
where the menu comes from, `Receipt` is the only place that knows the paper
width, and the print action in `ReceiptDialog` is where the bytes would go to
`escpos_receipt` over TCP.

## Licence

MIT.
