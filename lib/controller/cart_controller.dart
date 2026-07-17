import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/cart_model.dart';
import '../model/product_model.dart';

class CartController extends ChangeNotifier {
  static List<CartModel> cartItems = [];

  Future<void> addToCart(ProductModel product, int quantity) async {
    int index = cartItems.indexWhere((e) => e.product.id == product.id);

    if (index != -1) {
      cartItems[index].quantity += quantity;
    } else {
      cartItems.add(CartModel(product: product, quantity: quantity));
    }
    await saveToPrefs();
    notifyListeners();
  }

  Future<void> removeItem(int index) async {
    cartItems.removeAt(index);
    await saveToPrefs();
    notifyListeners();
  }

  Future<void> increment(int index) async {
    cartItems[index].quantity++;
    await saveToPrefs();
    notifyListeners();
  }

  Future<void> decrement(int index) async {
    if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
      await saveToPrefs();
      notifyListeners();
    }
  }

  double getTotal() {
    double total = 0;
    for (var item in cartItems) {
      total += item.totalPrice;
    }
    return total;
  }

  static Future<void> saveToPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString("currentUserEmail");
    if (email != null) {
      List<String> data = cartItems.map((e) => jsonEncode(e.toJson())).toList();
      await prefs.setStringList("cart_$email", data);
    }
  }

  static Future<void> loadFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString("currentUserEmail");
    if (email != null) {
      List<String>? data = prefs.getStringList("cart_$email");
      if (data != null) {
        cartItems = data.map((e) => CartModel.fromJson(jsonDecode(e))).toList();
      } else {
        cartItems = [];
      }
    }
  }

  static Future<void> clearCart() async {
    cartItems.clear();
  }
}
