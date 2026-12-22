import 'money.dart';

/// One thing the till can sell.
class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.price,
    required this.category,
  });

  final String id;

  /// The name as the staff say it.
  final String name;

  /// The name as the customer reads it on the receipt.
  final String nameAr;

  final Money price;
  final String category;
}
