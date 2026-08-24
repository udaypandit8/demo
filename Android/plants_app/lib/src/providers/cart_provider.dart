import 'package:flutter/material.dart';

import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {

  final List<ProductModel> cartItems = [];

  // ADD TO CART
  void addToCart(ProductModel product) {

    int existingIndex = cartItems.indexWhere(
          (item) => item.name == product.name,
    );

    if (existingIndex >= 0) {

      cartItems[existingIndex].quantity++;

    } else {

      cartItems.add(product);

    }

    notifyListeners();
  }

  // REMOVE ITEM
  void removeItem(ProductModel product) {

    cartItems.remove(product);

    notifyListeners();
  }

  // INCREASE QUANTITY
  void increaseQty(ProductModel product) {

    product.quantity++;

    notifyListeners();
  }

  // DECREASE QUANTITY
  void decreaseQty(ProductModel product) {

    if (product.quantity > 1) {

      product.quantity--;

    }

    notifyListeners();
  }

  // TOTAL PRICE
  int get totalPrice {

    int total = 0;

    for (var item in cartItems) {

      total += item.price * item.quantity;
    }

    return total;
  }
  void clearCart() {

    cartItems.clear();

    notifyListeners();
  }
}