import 'package:flutter/material.dart';

import 'Homepage.dart';
import 'Searchpage.dart';
import 'Sittingpage.dart';
import 'checboxpage.dart';

class Indexpage extends StatefulWidget {
  const Indexpage({super.key});

  @override
  State<Indexpage> createState() => _IndexpageState();
}

class _IndexpageState extends State<Indexpage> {
  int _bottomNavIndex = 0;

  List<Widget> _pages = [
    Center(
      child: Text(
        "مرحباً بك في التطبيق 🌸",
        style: TextStyle(
          fontSize: 26,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    ),
    Searchpage(),
    Settingpage(),
    checboxpage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // خلفية بتدرج بنفسجي
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF8A2BE2), // بنفسجي فاتح
              Color(0xFF4B0082), // بنفسجي غامق
            ],
          ),
        ),
        child: IndexedStack(
          index: _bottomNavIndex,
          children: _pages,
        ),
      ),

      appBar: AppBar(
        title: Text(
          _gettitle(_bottomNavIndex),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF6A0DAD), // بنفسجي
        centerTitle: true,
        elevation: 0,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _bottomNavIndex,
        onTap: (index) {
          setState(() {
            _bottomNavIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF6A0DAD),
        unselectedItemColor: Colors.grey[600],
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'الرئيسية'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'البحث'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'الاعدادات'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.check_box),
              label: 'checkbox'
          ),
        ],
      ),
    );
  }

  String _gettitle(int index) {
    switch (index) {
      case 0:
        return 'الصفحة الرئيسية';
      case 1:
        return 'صفحة البحث';
      case 2:
        return 'صفحة الإعدادات';
      case 3:
        return 'Checkbox';
      default:
        return 'تطبيق';
    }
  }
}