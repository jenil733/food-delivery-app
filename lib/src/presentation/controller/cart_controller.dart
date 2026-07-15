import 'package:get/get.dart';

class CartController extends GetxController {
  final RxList<CartItem> items = <CartItem>[].obs;

  int get totalAmount =>
      items.fold(0, (total, item) => total + (item.price * item.quantity));

  int get itemCount => items.fold(0, (total, item) => total + item.quantity);

  void addItem({
    required String name,
    required String image,
    required int price,
  }) {
    final existingIndex = items.indexWhere((item) => item.name == name);
    if (existingIndex >= 0) {
      final existing = items[existingIndex];
      items[existingIndex] = existing.copyWith(quantity: existing.quantity + 1);
      return;
    }
    items.add(CartItem(name: name, image: image, price: price));
  }

  void increaseQuantity(int index) {
    final item = items[index];
    items[index] = item.copyWith(quantity: item.quantity + 1);
  }

  void decreaseQuantity(int index) {
    final item = items[index];
    if (item.quantity == 1) {
      items.removeAt(index);
    } else {
      items[index] = item.copyWith(quantity: item.quantity - 1);
    }
  }

  void removeItem(int index) => items.removeAt(index);

  void clearCart() => items.clear();

  int quantityFor(String name) {
    final index = items.indexWhere((item) => item.name == name);
    return index < 0 ? 0 : items[index].quantity;
  }

  void decreaseItemByName(String name) {
    final index = items.indexWhere((item) => item.name == name);
    if (index >= 0) decreaseQuantity(index);
  }
}

class CartItem {
  const CartItem({
    required this.name,
    required this.image,
    required this.price,
    this.quantity = 1,
  });

  final String name;
  final String image;
  final int price;
  final int quantity;

  CartItem copyWith({int? quantity}) => CartItem(
    name: name,
    image: image,
    price: price,
    quantity: quantity ?? this.quantity,
  );
}
