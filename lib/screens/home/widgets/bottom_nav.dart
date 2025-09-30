import 'package:coffee/controllers/nav_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.put(NavController());

    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Color.fromRGBO(27, 112, 106, 1),
          borderRadius: BorderRadius.circular(50),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: GNav(
          gap: 5,
          backgroundColor: Colors.transparent,
          color: Colors.white,
          activeColor: Colors.white,
          tabBackgroundColor: Color.fromRGBO(255, 134, 46, 1),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          selectedIndex: nav.currentIndex.value,
          onTabChange: (i) => nav.currentIndex.value = i,
          tabs: const [
            GButton(icon: Icons.home_outlined, text: 'Home'),
            GButton(icon: Icons.favorite_outline, text: 'Favorites'),
            GButton(icon: Icons.shopping_cart_outlined, text: 'Cart'),
            GButton(icon: Icons.person_outline, text: 'Profile'),
          ],
        ),
      ),
    );
  }
}
