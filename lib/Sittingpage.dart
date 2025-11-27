import 'package:flutter/material.dart';

class Settingpage extends StatelessWidget {
  const Settingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings, size: 30, color: Color(0xFF6A0DAD)), // بنفسجي

          SizedBox(height: 16),
          Text(
            'الاعدادات',
            style: TextStyle(
              fontSize: 24,
              color: Color(0xFF4B0082),
            ),
          ),

          SizedBox(height: 30),

          // أيقونات الإعدادات تحت بعض
          Column(
            children: [
              Column(
                children: [
                  Icon(Icons.wifi, size: 32, color: Colors.blue),
                  Text("Wi-Fi", style: TextStyle(color: Colors.blue)),
                ],
              ),
              SizedBox(height: 25),

              Column(
                children: [
                  Icon(Icons.bluetooth, size: 32, color: Colors.blue),
                  Text("Bluetooth", style: TextStyle(color: Colors.blue)),
                ],
              ),
              SizedBox(height: 25),

              Column(
                children: [
                  Icon(Icons.volume_up, size: 32, color: Color(0xFF4B0082)),
                  Text("الصوت", style: TextStyle(color: Color(0xFF4B0082))),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class kkk extends StatelessWidget {
  const kkk({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}