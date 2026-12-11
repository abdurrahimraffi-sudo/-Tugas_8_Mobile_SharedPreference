import 'food.dart';

class CartItem {
  final Food food;
  int qty;

  CartItem({required this.food, required this.qty});

  int get subtotal => food.price * qty;
}
