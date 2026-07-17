import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/product_model.dart';

class WishlistController extends ChangeNotifier {
  static List<ProductModel> wishlistItems = [];

  Future<void> toggleWishlist(ProductModel product) async {
    if (wishlistItems.any((e) => e.id == product.id)) {
      wishlistItems.removeWhere((e) => e.id == product.id);
    } else {
      wishlistItems.add(product);
    }
    await saveToPrefs();
    notifyListeners();
  }

  bool isWishlist(ProductModel product) {
    return wishlistItems.any((e) => e.id == product.id);
  }

  static Future<void> saveToPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString("currentUserEmail");
    if (email != null) {
      List<String> data = wishlistItems.map((e) => jsonEncode(e.toJson())).toList();
      await prefs.setStringList("wishlist_$email", data);
    }
  }

  static Future<void> loadFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString("currentUserEmail");
    if (email != null) {
      List<String>? data = prefs.getStringList("wishlist_$email");
      if (data != null) {
        wishlistItems = data.map((e) => ProductModel.fromJson(jsonDecode(e))).toList();
      } else {
        wishlistItems = [];
      }
    }
  }

  static Future<void> clearWishlist() async {
    wishlistItems.clear();
  }
}
