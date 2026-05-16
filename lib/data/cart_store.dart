import 'package:flutter/material.dart';

import '../models/product.dart';

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }
}

class CartStore extends ValueNotifier<List<CartItem>> {
  CartStore() : super([]);

  int get itemCount {
    var count = 0;
    for (final item in value) {
      count += item.quantity;
    }
    return count;
  }

  double get totalPrice {
    var total = 0.0;
    for (final item in value) {
      total += item.product.price * item.quantity;
    }
    return total;
  }

  String get formattedTotalPrice => '\$${totalPrice.toStringAsFixed(2)}';

  void add(Product product) {
    final items = List<CartItem>.from(value);
    final index = items.indexWhere((item) => item.product.id == product.id);

    if (index == -1) {
      items.add(CartItem(product: product, quantity: 1));
    } else {
      final oldItem = items[index];
      items[index] = oldItem.copyWith(quantity: oldItem.quantity + 1);
    }

    value = items;
  }

  void increase(Product product) {
    add(product);
  }

  void decrease(Product product) {
    final items = List<CartItem>.from(value);
    final index = items.indexWhere((item) => item.product.id == product.id);

    if (index == -1) {
      return;
    }

    final oldItem = items[index];
    if (oldItem.quantity <= 1) {
      items.removeAt(index);
    } else {
      items[index] = oldItem.copyWith(quantity: oldItem.quantity - 1);
    }

    value = items;
  }

  void remove(Product product) {
    value = value.where((item) => item.product.id != product.id).toList();
  }

  void clearCart() {
    value = [];
  }
}

final CartStore cartStore = CartStore();
