import 'package:flutter/material.dart';
import 'data.dart';
import 'events_page.dart';
import 'search_page.dart';
import 'saved_page.dart';
import 'profile_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      EventsPage(onRefresh: () => setState(() {})),
      SearchPage(onRefresh: () => setState(() {})),
      SavedPage(onRefresh: () => setState(() {})),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        type: BottomNavigationBarType.fixed,
        backgroundColor: navyColor,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 28), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search, size: 28), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.event_available_outlined, size: 28), label: 'Saved'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined, size: 28), label: 'Profile'),
        ],
      ),
    );
  }
}