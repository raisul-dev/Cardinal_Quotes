import 'package:cardinal_quotes/themes/theme.dart';
import 'package:flutter/material.dart';

class HomeTabs extends StatelessWidget {
  const HomeTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          tabItem('assets/images/popular.png', 'Popular', secondaryColor),
          tabItem('assets/images/latest.png', 'latest', secondaryColor),
          tabItem('assets/images/grief & loss.png', 'grief & loss', secondaryColor),
          tabItem('assets/images/poems & poetry.png', 'poems & poetry', secondaryColor),
          tabItem('assets/images/remembering.png', 'remembering', secondaryColor),
        ],
      ),
    );
  }

  Widget tabItem(String imagePath, String text, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(
            imagePath,
            width: 24,
            height: 24,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
