import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/cart.dart';
import '../../state/providers.dart';

/// The order on the right: lines, totals and the button that closes the sale.
class CartPanel extends ConsumerWidget {
  const CartPanel({required this.onCharge, super.key});

  final VoidCallback onCharge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final notifier = ref.read(cartProvider.notifier);
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('الطلب', style: theme.textTheme.titleLarge),
                Text(
                  '${cart.itemCount} item${cart.itemCount == 1 ? '' : 's'}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: cart.isEmpty
                  ? Center(
                      child: Text(
                        'Tap a menu item to start an order',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.separated(
                      itemCount: cart.lines.length,
                      separatorBuilder: (context, index) =>
                          const Divider(height: 18),
                      itemBuilder: (context, index) {
                        final line = cart.lines[index];
                        return _CartRow(
                          line: line,
                          onAdd: () => notifier.add(line.item),
                          onRemove: () => notifier.remove(line.item),
                        );
                      },
                    ),
            ),
            const Divider(height: 24),
            _TotalRow(label: 'Subtotal', value: cart.subtotal.format()),
            _TotalRow(
              label: 'VAT ${(cart.vatRate * 100).round()}%',
              value: cart.vat.format(),
            ),
            const SizedBox(height: 6),
            _TotalRow(
              label: 'Total',
              value: '${cart.total.format()} EGP',
              emphasised: true,
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: cart.isEmpty ? null : onCharge,
              icon: const Icon(Icons.receipt_long),
              label: const Text('Charge'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartRow extends StatelessWidget {
  const _CartRow(
      {required this.line, required this.onAdd, required this.onRemove});

  final CartLine line;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                line.item.nameAr,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium,
              ),
              Text(
                '${line.item.price.format()} each',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onRemove,
          icon: const Icon(Icons.remove_circle_outline, size: 20),
          tooltip: 'Remove one',
          visualDensity: VisualDensity.compact,
        ),
        Text('${line.quantity}', style: theme.textTheme.titleMedium),
        IconButton(
          onPressed: onAdd,
          icon: const Icon(Icons.add_circle_outline, size: 20),
          tooltip: 'Add one',
          visualDensity: VisualDensity.compact,
        ),
        SizedBox(
          width: 64,
          child: Text(
            line.total.format(),
            textAlign: TextAlign.right,
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow(
      {required this.label, required this.value, this.emphasised = false});

  final String label;
  final String value;
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style =
        emphasised ? theme.textTheme.titleLarge : theme.textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}
