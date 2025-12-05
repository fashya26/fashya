import 'cart_item.dart';

class Cart {
  static List<CartItem> items = [];

  static void addItem(CartItem item) {
    items.add(item);
  }

  static void removeItem(int index) {
    items.removeAt(index);
  }

  static double getTotal() {
    double total = 0;
    for (var item in items) {
      total += item.price;
    }
    return total;
  }
}
