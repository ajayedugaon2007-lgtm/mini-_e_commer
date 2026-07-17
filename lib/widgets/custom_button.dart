import 'package:flutter/material.dart';

class CustomBottomNavbar
    extends StatelessWidget {

  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return BottomNavigationBar(

      currentIndex: currentIndex,

      type:
      BottomNavigationBarType.fixed,

      selectedItemColor:
      Colors.orange,

      unselectedItemColor:
      Colors.grey,

      onTap: onTap,

      items: const [

        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),

        BottomNavigationBarItem(
          icon:
          Icon(Icons.shopping_cart),
          label: "Cart",
        ),

        BottomNavigationBarItem(
          icon:
          Icon(Icons.favorite),
          label: "Wishlist",
        ),

        BottomNavigationBarItem(
          icon:
          Icon(Icons.person),
          label: "Profile",
        ),
      ],
    );
  }
}