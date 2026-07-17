import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/cart_controller.dart';
import '../controller/wishlist_controller.dart';
import 'cart_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'wishlist_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const CartScreen(),
    const WishlistScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Consumer<CartController>(
              builder: (context, controller, child) {
                return Badge(
                  label: Text(CartController.cartItems.length.toString()),
                  isLabelVisible: CartController.cartItems.isNotEmpty,
                  child: const Icon(Icons.shopping_cart),
                );
              },
            ),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Consumer<WishlistController>(
              builder: (context, controller, child) {
                return Badge(
                  label: Text(WishlistController.wishlistItems.length.toString()),
                  isLabelVisible: WishlistController.wishlistItems.isNotEmpty,
                  child: const Icon(Icons.favorite),
                );
              },
            ),
            label: "Wishlist",
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
