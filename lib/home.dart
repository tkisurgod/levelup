
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:levelup/config/colors.dart';
import 'package:levelup/dashboard.dart';
import 'package:levelup/history.dart';
import 'package:levelup/profile.dart';
import 'package:levelup/target.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _position = 0;

  final List<Widget> _screens = const [
    UserDashboard(),
    UserTargets(),
    UserHistory(),
    UserProfile(),
  ];

  final List<String> _titles = const [
    "Dashboard",
    "Targets",
    "History",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(_titles[_position]),
        backgroundColor: primaryColor,
        foregroundColor: secondaryColor,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Get.offAllNamed("/"),
          ),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: primaryColor,
        color: secondaryColor,
        buttonBackgroundColor: secondaryColor,
        height: 60,
        animationDuration: const Duration(milliseconds: 300),
        index: _position,
        items: const <Widget>[
          Icon(Icons.home, size: 28, color: Color.fromARGB(255, 246, 242, 242)),
          Icon(Icons.games_outlined, size: 28, color: Color.fromARGB(255, 245, 241, 241)),
          Icon(Icons.history, size: 28, color: Color.fromARGB(255, 250, 249, 249)),
          Icon(Icons.person, size: 28, color: Color.fromARGB(255, 255, 249, 249)),
        ],
        onTap: (index) {
          setState(() {
            _position = index;
          });
        },
      ),
      body: _screens[_position],
    );
  }
}
