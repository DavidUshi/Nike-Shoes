import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class ButtomNav extends StatelessWidget {
  final void Function(int)? onTabChange;
  const ButtomNav({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GNav(
        tabs: [
          GButton(icon: Icons.home, text: 'Shop'),
          GButton(icon: Icons.shopping_bag_rounded, text: 'Cart'),
        ],
        mainAxisAlignment: MainAxisAlignment.center,
        backgroundColor: Colors.grey[350]!,
        color: Colors.grey[500],
        activeColor: Colors.grey.shade800,
        tabBackgroundColor: Colors.grey.shade50,
        tabActiveBorder: Border.all(color: Colors.black38),
        tabBorderRadius: 15,
        onTabChange: onTabChange,
        tabMargin: EdgeInsets.symmetric(horizontal: 10),
      ),
    );
  }
}
