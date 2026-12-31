import 'package:flutter/foundation.dart';

import '../models/equipment.dart';

class CartEntry {
  final Equipment item;
  final int quantity;

  const CartEntry({required this.item, required this.quantity});

  double get lineTotal => item.price * quantity;

  CartEntry copyWith({int? quantity}) => CartEntry(item: item, quantity: quantity ?? this.quantity);
}

class CartService {
  CartService._();

  static final ValueNotifier<List<CartEntry>> items = ValueNotifier<List<CartEntry>>(<CartEntry>[]);

  static void add(Equipment item) {
    final list = List<CartEntry>.from(items.value);
    final index = list.indexWhere((e) => e.item.id == item.id);
    if (index >= 0) {
      list[index] = list[index].copyWith(quantity: list[index].quantity + 1);
    } else {
      list.add(CartEntry(item: item, quantity: 1));
    }
    items.value = list;
  }

  static void remove(int itemId) {
    items.value = items.value.where((e) => e.item.id != itemId).toList();
  }

  static void increment(int itemId) {
    items.value = items.value.map((e) {
      if (e.item.id == itemId) return e.copyWith(quantity: e.quantity + 1);
      return e;
    }).toList();
  }

  static void decrement(int itemId) {
    final list = <CartEntry>[];
    for (final e in items.value) {
      if (e.item.id == itemId) {
        if (e.quantity > 1) list.add(e.copyWith(quantity: e.quantity - 1));
        // if quantity becomes 0, remove it
      } else {
        list.add(e);
      }
    }
    items.value = list;
  }

  static double get total => items.value.fold(0.0, (sum, e) => sum + e.lineTotal);

  static int get count => items.value.fold(0, (sum, e) => sum + e.quantity);

  static void clear() {
    items.value = <CartEntry>[];
  }
}
