import 'package:flutter/material.dart';

class CartProvider {
  static List cartItems = [];

  static void addToCart(Map product) {
    cartItems.add(product);
  }

  static double getTotal() {
    double total = 0;
    for (var item in cartItems) {
      total += double.parse(item['price'].toString());
    }
    return total;
  }
}
