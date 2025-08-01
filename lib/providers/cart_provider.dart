import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shoping_cart_app/models/product_model.dart';
import 'package:shoping_cart_app/services/shared_service.dart';

class CartProvider extends ChangeNotifier {
  List<ProductModel> _cartItems = [];
  List<ProductModel> get cartItems => _cartItems;

  void addCart(ProductModel product) {
    final index = _cartItems.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      _cartItems[index].quantity += 1;
    } else {
      _cartItems.add(product);
    }
    print('Adding product: ${product.name}, id: ${product.id}');
    saveCarToPrefs();
    notifyListeners();
  }

  void saveCarToPrefs() {
    List<String> jsonList = _cartItems
        .map((e) => jsonEncode(e.toJson()))
        .toList();
    SharedService.setCart(jsonList);
  }

  void loadCartFromprefs() {
    List<String> jsonList = SharedService.getCart();
    _cartItems = jsonList
        .map((e) => ProductModel.fromJson(jsonDecode(e)))
        .toList();
    notifyListeners();
  }

  void removeFromCart(ProductModel product) {
    _cartItems.removeWhere((p) => p.id == product.id);
    saveCarToPrefs();
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    saveCarToPrefs();
    notifyListeners();
  }

  void increaseQuantity(ProductModel product) {
    final index = _cartItems.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      _cartItems[index].quantity++;
      saveCarToPrefs();
      notifyListeners();
    }
  }

  void decreaseQuantity(ProductModel product) {
    final index = _cartItems.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        removeFromCart(product);
      }
      saveCarToPrefs();
      notifyListeners();
    }
  }

  double get totalPrice =>
      _cartItems.fold(0.0, (sum, item) => sum + item.price * item.quantity);
}
