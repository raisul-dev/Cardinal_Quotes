import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFFFEF0D6), // light beige background
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
          
            DrawerItem(icon: Icons.explore, title: 'Explore'),
            DrawerItem(icon: Icons.local_fire_department, title: 'Popular'),
            DrawerItem(icon: Icons.fiber_new, title: 'Latest'),
            DrawerItem(icon: Icons.music_note, title: 'Cardinal Sound'),
            DrawerItem(icon: Icons.music_note, title: 'Natural Sound'),
            DrawerItem(icon: Icons.bedtime, title: 'Sleeping'),
            DrawerItem(icon: Icons.self_improvement, title: 'Meditation'),
            DrawerItem(icon: Icons.accessibility_new, title: 'Breathing Exercise'),
            DrawerItem(icon: Icons.headphones, title: 'Meditational Audios'),
            DrawerItem(icon: Icons.timer, title: 'Short Meditation'),
            DrawerItem(icon: Icons.format_quote, title: 'Top Quotes'),
            DrawerItem(icon: Icons.favorite, title: 'Soul Check-In'),
            DrawerItem(icon: Icons.book, title: 'Sacred Journals'),
            DrawerItem(icon: Icons.note, title: 'Medicine Note'),
            DrawerItem(icon: Icons.card_giftcard, title: 'Memorial Card'),
            DrawerItem(icon: Icons.save, title: 'Save'),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Log Out'),
              onTap: () {
                // Add logout functionality
              },
            ),
          ],
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const DrawerItem({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        // Add navigation functionality here
      },
    );
  }
}
