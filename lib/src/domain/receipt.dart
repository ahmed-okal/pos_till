import 'cart.dart';

/// Turns a cart into the lines a 32-column receipt printer prints.
///
/// This is the part of the app that has to be exactly right, so it is pure
/// Dart with no widgets: the tests call it directly.
class Receipt {
  const Receipt({
    required this.cart,
    required this.table,
    required this.tillNumber,
    required this.time,
    this.columns = 32,
  });

  final Cart cart;
  final String table;
  final String tillNumber;
  final DateTime time;

  /// Columns across the paper. 32 is 58 mm paper at the standard font.
  final int columns;

  List<String> get lines {
    final out = <String>[
      _centre('كافيه النخيل'),
      _centre('CAFE EL NAKHEEL'),
      _rule(),
      'طاولة $table - تيل $tillNumber',
      _stamp(),
      _rule(),
    ];

    for (final line in cart.lines) {
      out.add(
          _row('${line.quantity} x ${line.item.nameAr}', line.total.format()));
    }

    out
      ..add(_rule())
      ..add(_row('الإجمالي', cart.subtotal.format()))
      ..add(_row('ض.ق.م ${(cart.vatRate * 100).round()}%', cart.vat.format()))
      ..add(_row('المدفوع', cart.total.format()))
      ..add(_rule())
      ..add(_centre('شكراً لزيارتكم'));
    return out;
  }

  /// The receipt as one string, which is what a test or a printer wants.
  String get text => lines.join('\n');

  String _centre(String text) {
    final length = text.runes.length;
    if (length >= columns) return text;
    final left = (columns - length) ~/ 2;
    return '${' ' * left}$text';
  }

  String _row(String label, String value) {
    final gap = columns - label.runes.length - value.runes.length;
    if (gap < 1) return '$label $value';
    return '$label${' ' * gap}$value';
  }

  String _rule() => '-' * columns;

  String _stamp() {
    String two(int value) => value.toString().padLeft(2, '0');
    return '${two(time.day)}/${two(time.month)}/${time.year} '
        '${two(time.hour)}:${two(time.minute)}';
  }
}
