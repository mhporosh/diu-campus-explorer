import 'package:flutter/material.dart';

import '../services/app_drawer.dart';
import '../services/app_routes.dart';
import 'about_us_page.dart';
import 'home_page.dart';
import 'students_page.dart';

class AppShellPage extends StatefulWidget {
  const AppShellPage({super.key, required this.initialIndex});

  final int initialIndex;

  @override
  State<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends State<AppShellPage> {
  late int _currentIndex;

  static const List<String> _titles = [
    'DIU Campus Explorer',
    'Students',
    'About Us',
  ];

  static const List<Widget> _pages = [
    HomePage(),
    StudentsPage(),
    AboutUsPage(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onBottomNavTap(int index) {
    if (index == _currentIndex) {
      return;
    }
    Navigator.pushReplacementNamed(context, AppRoutes.routeForTab(index));
  }

  @override
  Widget build(BuildContext context) {
    final String currentRoute = AppRoutes.routeForTab(_currentIndex);

    return Scaffold(
      appBar: AppBar(title: Text(_titles[_currentIndex])),
      drawer: AppDrawer(currentRoute: currentRoute),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onBottomNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Students'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About US'),
        ],
      ),
    );
  }
}
