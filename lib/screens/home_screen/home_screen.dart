import 'package:cardinal_quotes/screens/home_screen/home_widgets/BottomNavigationBar.dart';
import 'package:cardinal_quotes/screens/home_screen/home_widgets/category_card.dart';
import 'package:cardinal_quotes/screens/home_screen/home_widgets/home_tabs.dart';
import 'package:cardinal_quotes/screens/page/SoundPage.dart';
import 'package:cardinal_quotes/screens/page/SoulPage.dart';
import 'package:cardinal_quotes/screens/page/TopPage.dart';
import 'package:cardinal_quotes/screens/page/MorePage.dart';
import 'package:cardinal_quotes/themes/theme.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // All pages for the bottom nav
  final List<Widget> _pages = [
    SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 30.0, left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.menu, color:secondaryColor),
                const SizedBox(width: 10),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: HomeTabs(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: CategoryGrid(),
            ),
          ],
        ),
      ),
    ),
    const Soundpage(),
    const Soulpage(),
    const Toppage(),
    const Morepage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
