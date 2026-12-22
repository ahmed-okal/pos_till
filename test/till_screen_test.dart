import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_till/src/ui/till_screen.dart';

void main() {
  Future<void> pumpTill(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1600, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: TillScreen())),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('adding an item updates the order and the total', (tester) async {
    await pumpTill(tester);

    expect(find.text('Tap a menu item to start an order'), findsOneWidget);

    await tester.tap(find.text('لاتيه').first);
    await tester.pumpAndSettle();

    expect(find.text('Tap a menu item to start an order'), findsNothing);
    expect(find.text('1 items'), findsOneWidget);
    expect(find.text('28.50 EGP'), findsOneWidget);
  });

  testWidgets('charging shows the receipt', (tester) async {
    await pumpTill(tester);

    await tester.tap(find.text('مياه').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Charge'));
    await tester.pumpAndSettle();

    expect(find.text('Receipt'), findsOneWidget);
    expect(find.textContaining('كافيه النخيل'), findsWidgets);
    expect(find.text('Print'), findsOneWidget);
  });
}
