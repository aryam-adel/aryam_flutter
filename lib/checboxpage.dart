import 'package:flutter/material.dart';

class checboxpage extends StatefulWidget {
  const checboxpage({super.key});

  @override
  State<checboxpage> createState() => _checboxpageState();
}

class _checboxpageState extends State<checboxpage> {
  bool _icCheck = false;
  bool _icCheck1 = false;
  String? _selectRoidi = 'الخيار الاول';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // عنوان
          Text(
            'مربعات الإعدادات',
            style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(height: 20),

          // استبدال مربع الاختيار بمفتاح Switch
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'وضع الليل',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              Switch(
                value: _icCheck,
                activeColor: Colors.white,
                activeTrackColor: Color(0xFF6A0DAD),
                inactiveThumbColor: Colors.grey,
                onChanged: (bool value) {
                  setState(() {
                    _icCheck = value;
                  });
                },
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'تشغيل USB',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              Switch(
                value: _icCheck1,
                activeColor: Colors.white,
                activeTrackColor: Color(0xFF8A2BE2),
                inactiveThumbColor: Colors.grey,
                onChanged: (bool value) {
                  setState(() {
                    _icCheck1 = value;
                  });
                },
              ),
            ],
          ),

          if (_icCheck)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                'الوضع الليلي مفعل',
                style: TextStyle(color: Colors.greenAccent, fontSize: 16),
              ),
            ),

          SizedBox(height: 30),

          // خيارات الراديو نفسها ولكن بتنسيق أبيض
          RadioListTile(
            title: Text(
              'الخيار الاول',
              style: TextStyle(color: Colors.white),
            ),
            value: 'الخيار الاول',
            activeColor: Colors.white,
            groupValue: _selectRoidi,
            onChanged: (String? value) {
              setState(() {
                _selectRoidi = value;
              });
            },
          ),

          RadioListTile(
            title: Text(
              'الخيار الثاني',
              style: TextStyle(color: Colors.white),
            ),
            value: 'الخيار الثاني',
            activeColor: Colors.white,
            groupValue: _selectRoidi,
            onChanged: (String? value) {
              setState(() {
                _selectRoidi = value;
              });
            },
          ),

          if (_selectRoidi != null)
            Text(
              'لقد اخترت $_selectRoidi',
              style: TextStyle(color: Colors.greenAccent, fontSize: 16),
            ),
        ],
      ),
    );
  }
}