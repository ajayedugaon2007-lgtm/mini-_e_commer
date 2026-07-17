import 'package:flutter/material.dart';
import '../controller/autho_controller.dart';
import '../controller/cart_controller.dart';
import '../controller/wishlist_controller.dart';
import 'dashbord_screen.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  AuthController controller =
  AuthController();

  @override
  void initState() {
    super.initState();
    check();
  }

  void check() async {

    bool login =
    await controller.checkLogin();

    if (login) {
      await CartController.loadFromPrefs();
      await WishlistController.loadFromPrefs();
    }

    Future.delayed(
      const Duration(seconds: 2),
          () {

        if (login) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const DashboardScreen(),
            ),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const LoginScreen(),
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child:
        CircularProgressIndicator(),
      ),
    );
  }
}