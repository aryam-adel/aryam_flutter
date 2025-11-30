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

  // Controller للحقل الأول والثاني
  TextEditingController _firstController = TextEditingController();
  TextEditingController _secondController = TextEditingController();

  List<Widget> _pages() => [
        // الصفحة الرئيسية مع الحقول والزر
        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                "مرحباً بك في التطبيق 🌸",
                style: TextStyle(
                  fontSize: 26,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),

              // الحقل الأول داخل Container جميل
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _firstController,
                  decoration: InputDecoration(
                    hintText: "اكتب هنا...",
                    border: InputBorder.none,
                  ),
                ),
              ),

              SizedBox(height: 20),

              // زر النسخ
              GestureDetector(
                onTap: () {
                  setState(() {
                    _secondController.text = _firstController.text;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF8A2BE2), Color(0xFF6A0DAD)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "انسخ النص",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // الحقل الثاني (عرض)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _secondController,
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: "سيظهر النص هنا",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),

        // الصفحات الأخرى كما هي
        Searchpage(),
        SittingsPage(),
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
          children: _pages(),
        ),
      ),

      appBar: AppBar(
        title: Text(
          _gettitle(_bottomNavIndex),
          style:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF6A0DAD),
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
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'البحث'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الاعدادات'),
          BottomNavigationBarItem(icon: Icon(Icons.check_box), label: 'Checkbox'),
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
