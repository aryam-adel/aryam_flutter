import 'package:flutter/material.dart';

class SittingsPage extends StatefulWidget {
  const SittingsPage({super.key});

  @override
  State<SittingsPage> createState() => _SittingsPageState();
}

class _SittingsPageState extends State<SittingsPage> {
  bool _nightMode = false;
  bool _usbOn = false;
  String? _selectOption = 'الخيار الاول';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A2E), // خلفية داكنة جميلة
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            SizedBox(height: 20),

            /// ----------- عنوان الإعدادات + الأيقونة -----------
            Icon(Icons.settings, size: 45, color: Color(0xFF9B4DFF)),
            SizedBox(height: 12),

            Text(
              'الإعدادات',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 35),

            /// ----------- أيقونات علوية (WiFi - Bluetooth - الصوت) -----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Icon(Icons.wifi, size: 32, color: Colors.blueAccent),
                    Text("Wi-Fi", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.bluetooth, size: 32, color: Colors.blueAccent),
                    Text("Bluetooth", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.volume_up, size: 32, color: Color(0xFFB58BFF)),
                    Text("الصوت", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),

            SizedBox(height: 40),

            /// ----------- العنوان الفرعي -----------
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'مربعات الإعدادات',
                style: TextStyle(
                  fontSize: 20,
                  color: Color(0xFFE0D6FF),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 20),

            /// ----------- زر وضع الليل -----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'وضع الليل',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Switch(
                  value: _nightMode,
                  activeColor: Colors.white,
                  activeTrackColor: Color(0xFF6A0DAD),
                  inactiveThumbColor: Colors.grey,
                  onChanged: (value) {
                    setState(() => _nightMode = value);
                  },
                ),
              ],
            ),

            if (_nightMode)
              Padding(
                padding: EdgeInsets.only(top: 5),
                child: Text('الوضع الليلي مفعل',
                    style: TextStyle(color: Colors.greenAccent)),
              ),

            SizedBox(height: 20),

            /// ----------- تشغيل USB -----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'تشغيل USB',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Switch(
                  value: _usbOn,
                  activeColor: Colors.white,
                  activeTrackColor: Color(0xFF8A2BE2),
                  inactiveThumbColor: Colors.grey,
                  onChanged: (value) {
                    setState(() => _usbOn = value);
                  },
                ),
              ],
            ),

            SizedBox(height: 35),

            /// ----------- خيارات الراديو -----------
            RadioListTile(
              title: Text('English languges', style: TextStyle(color: Colors.white)),
              value: 'English languges',
              groupValue: _selectOption,
              activeColor: Colors.white,
              onChanged: (value) => setState(() => _selectOption = value),
            ),

            RadioListTile(
              title: Text('اللغة العربية', style: TextStyle(color: Colors.white)),
              value: 'اللغة العربية',
              groupValue: _selectOption,
              activeColor: Colors.white,
              onChanged: (value) => setState(() => _selectOption = value),
            ),

            if (_selectOption != null)
              Text(
                'لقد اخترت $_selectOption',
                style: TextStyle(color: Colors.greenAccent, fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}