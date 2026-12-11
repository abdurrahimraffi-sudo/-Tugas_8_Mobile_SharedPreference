import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/food.dart';

/// Menyimpan isi keranjang. Halaman mana pun bisa memantau [items]
/// lewat ValueListenableBuilder.
class CartService {
  CartService._();

  static final ValueNotifier<List<CartItem>> items =
      ValueNotifier<List<CartItem>>([]);

  static int get totalQty => items.value.fold(0, (s, e) => s + e.qty);
  static int get totalPrice => items.value.fold(0, (s, e) => s + e.subtotal);

  static void add(Food food, int qty) {
    final list = List<CartItem>.from(items.value);
    final index = list.indexWhere((e) => e.food.name == food.name);
    if (index >= 0) {
      list[index].qty += qty; // menu sama -> jumlah ditambah
    } else {
      list.add(CartItem(food: food, qty: qty));
    }
    items.value = list;
  }

  /// Menghapus item, mengembalikan posisi aslinya (dipakai untuk Batal).
  static int remove(CartItem item) {
    final list = List<CartItem>.from(items.value);
    final index = list.indexOf(item);
    if (index >= 0) {
      list.removeAt(index);
      items.value = list;
    }
    return index;
  }

  static void restore(CartItem item, int index) {
    final list = List<CartItem>.from(items.value);
    list.insert(index.clamp(0, list.length), item);
    items.value = list;
  }
}
