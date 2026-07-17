import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'cart_controller.dart';
import 'wishlist_controller.dart';

class AuthController {

  Future<String?> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      return "Fill all fields";
    }

    if (password != confirmPassword) {
      return "Password and Confirm Password must match";
    }

    if (password.length != 6) {
      return "Password must be 6 digits";
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, String> userData = {
      "name": name,
      "email": email,
      "password": password,
    };
    await prefs.setString("user_$email", jsonEncode(userData));

    return null;
  }

  Future<String?> login(
      String email,
      String password,
      ) async {

    if (email.isEmpty ||
        password.isEmpty) {
      return "Fill all fields";
    }

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    String? userJson = prefs.getString("user_$email");

    if (userJson == null) {
      return "No user found with this email. Please register.";
    }

    Map<String, dynamic> userData = jsonDecode(userJson);
    String? storedPassword = userData["password"];

    if (password != storedPassword) {
      return "Invalid password";
    }

    await prefs.setBool(
      "isLogin",
      true,
    );
    await prefs.setString("currentUserEmail", email);

    return null;
  }

  Future<bool> checkLogin() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    return prefs.getBool(
      "isLogin",
    ) ??
        false;
  }

  Future<Map<String, dynamic>?> getUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString("currentUserEmail");
    if (email != null) {
      String? userJson = prefs.getString("user_$email");
      if (userJson != null) {
        return jsonDecode(userJson);
      }
    }
    return null;
  }

  Future<void> logout() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    await prefs.remove("isLogin");
    await prefs.remove("currentUserEmail");

    await CartController.clearCart();
    await WishlistController.clearWishlist();
  }
}