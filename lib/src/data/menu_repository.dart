import '../domain/menu_item.dart';
import '../domain/money.dart';

/// The menu the till sells.
///
/// In a real till this comes from the POS backend; here it is a fixed list so
/// the app runs with no server. The shape is the point: the UI depends on a
/// list of [MenuItem], not on where it came from.
List<MenuItem> seedMenu() => const [
      MenuItem(
          id: 'latte',
          name: 'Latte',
          nameAr: 'لاتيه',
          price: Money(2500),
          category: 'Coffee'),
      MenuItem(
          id: 'flat-white',
          name: 'Flat white',
          nameAr: 'فلات وايت',
          price: Money(2800),
          category: 'Coffee'),
      MenuItem(
          id: 'espresso',
          name: 'Espresso',
          nameAr: 'إسبريسو',
          price: Money(1800),
          category: 'Coffee'),
      MenuItem(
          id: 'turkish',
          name: 'Turkish coffee',
          nameAr: 'قهوة تركي',
          price: Money(1500),
          category: 'Coffee'),
      MenuItem(
          id: 'croissant',
          name: 'Chocolate croissant',
          nameAr: 'كرواسون بالشوكولاتة',
          price: Money(1800),
          category: 'Bakery'),
      MenuItem(
          id: 'cake',
          name: 'Date cake',
          nameAr: 'كيكة بالتمر',
          price: Money(2200),
          category: 'Bakery'),
      MenuItem(
          id: 'water',
          name: 'Water',
          nameAr: 'مياه',
          price: Money(500),
          category: 'Drinks'),
      MenuItem(
          id: 'orange',
          name: 'Orange juice',
          nameAr: 'عصير برتقال',
          price: Money(2000),
          category: 'Drinks'),
    ];
