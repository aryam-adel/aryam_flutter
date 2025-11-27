import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // مربع البحث من أعلى
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: "ابحث هنا...",
              filled: true,
              fillColor: Color(0xFFE9D5FF), // بنفسجي فاتح
              prefixIcon: Icon(Icons.search, color: Color(0xFF6A0DAD)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Color(0xFF6A0DAD)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Color(0xFF6A0DAD)),
              ),
            ),
          ),
        ),

        // المحتوى الأصلي بدون تغيير
        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.search,
                  size: 30,
                  color: Color(0xFF6A0DAD), // بنفسجي
                ),
                SizedBox(height: 16),
                Text(
                  'البحث',
                  style: TextStyle(
                    fontSize: 24,
                    color: Color(0xFF4B0082), // بنفسجي غامق
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}