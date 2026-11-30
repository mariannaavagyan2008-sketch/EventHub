import 'package:flutter/material.dart';
import 'data.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {'icon': Icons.person_outline, 'title': 'Your info'},
      {'icon': Icons.event_note_outlined, 'title': 'Your events'},
      {'icon': Icons.tune, 'title': 'Settings'},
      {'icon': Icons.call_outlined, 'title': 'Contact us'},
      {'icon': Icons.help_outline, 'title': 'Help'},
    ];

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Profile',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: navyColor),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: const [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: lightCardColor,
                  child: Icon(Icons.face_3, size: 42, color: navyColor),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your Name', style: TextStyle(fontWeight: FontWeight.bold, color: navyColor)),
                    Text('Surname', style: TextStyle(fontWeight: FontWeight.bold, color: navyColor)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...menuItems.map((m) {
            return Column(
              children: [
                ListTile(
                  leading: Icon(m['icon'] as IconData, color: navyColor),
                  title: Text(m['title'].toString(), style: const TextStyle(color: navyColor)),
                  onTap: () {},
                ),
                const Divider(height: 1),
              ],
            );
          }),
        ],
      ),
    );
  }
}