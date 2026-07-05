import 'product.dart';

class CartModel {
  static final List<Product> _items = [];

  static List<Product> get items => _items;

  static void addProduct(Product product) {
    _items.add(product);
  }

  static void removeProduct(Product product) {
    _items.remove(product);
  }

  static double get totalPrice {
    double total = 0;
    for (var product in _items) {
      total += product.price;
    }
    return total;
  }
}