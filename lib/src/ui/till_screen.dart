import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/receipt.dart';
import '../state/providers.dart';
import 'widgets/cart_panel.dart';
import 'widgets/menu_card.dart';
import 'widgets/receipt_dialog.dart';

/// The till: the menu on the left, the order on the right.
class TillScreen extends ConsumerWidget {
  const TillScreen({this.now, super.key});

  /// Injected so a test can pin the receipt's timestamp.
  final DateTime? now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menu = ref.watch(menuProvider);
    final cart = ref.watch(cartProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('كافيه النخيل',
                      style:
                          theme.textTheme.titleLarge?.copyWith(fontSize: 26)),
                  const SizedBox(width: 12),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Text(
                      'CAFE EL NAKHEEL  -  TILL 1  -  TABLE 4',
                      style: theme.textTheme.labelSmall?.copyWith(
                        letterSpacing: 1.4,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${cart.itemCount} items',
                    style: theme.textTheme.labelLarge,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 210,
                          mainAxisExtent: 162,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: menu.length,
                        itemBuilder: (context, index) {
                          final item = menu[index];
                          return MenuCard(
                            item: item,
                            onTap: () =>
                                ref.read(cartProvider.notifier).add(item),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 420,
                      child: CartPanel(
                        onCharge: () {
                          final receipt = Receipt(
                            cart: ref.read(cartProvider),
                            table: '4',
                            tillNumber: '1',
                            time: now ?? DateTime.now(),
                          );
                          showDialog<void>(
                            context: context,
                            builder: (context) =>
                                ReceiptDialog(receipt: receipt),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
