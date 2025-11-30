import 'package:flutter/material.dart';

class checboxpage extends StatefulWidget {
  const checboxpage({super.key});

  @override
  State<checboxpage> createState() => _checboxpageState();
}

class _checboxpageState extends State<checboxpage> {
  bool _nightMode = false;
  bool _usbEnabled = false;
  String? _selectedOption = 'الخيار الاول';

  // Controllers للحساب الشخصي
  TextEditingController _nameController =
      TextEditingController(text: "اريام العامري");
  TextEditingController _emailController =
      TextEditingController(text: "aryam@example.com");
  TextEditingController _phoneController =
      TextEditingController(text: "+967 712345678");

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // صورة واسم الحساب
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage("assets/profile.jpg"),
                ),
                SizedBox(height: 12),
                Text(
                  _nameController.text,
                  style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 24),
              ],
            ),
          ),

          // مربعات الحساب الشخصي
          _buildInfoBox("الاسم", _nameController, Icons.person),
          SizedBox(height: 12),
          _buildInfoBox("البريد الإلكتروني", _emailController, Icons.email),
          SizedBox(height: 12),
          _buildInfoBox("رقم الهاتف", _phoneController, Icons.phone),
          SizedBox(height: 24),

          // Switches
          _buildSwitch("وضع الليل", _nightMode, (val) {
            setState(() {
              _nightMode = val;
            });
          }, activeColor: Color(0xFF6A0DAD)),

          _buildSwitch("تشغيل USB", _usbEnabled, (val) {
            setState(() {
              _usbEnabled = val;
            });
          }, activeColor: Color(0xFF8A2BE2)),

          if (_nightMode)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                'الوضع الليلي مفعل',
                style: TextStyle(color: Colors.greenAccent, fontSize: 16),
              ),
            ),

          SizedBox(height: 24),

          // Radio options
          Text(
            "خيارات إضافية",
            style: TextStyle(
                fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),

          _buildRadio("الخيار الاول"),
          _buildRadio("الخيار الثاني"),

          if (_selectedOption != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                'لقد اخترت $_selectedOption',
                style: TextStyle(color: Colors.greenAccent, fontSize: 16),
              ),
            ),
        ],
      ),
    );
  }

  // دالة لبناء مربعات الحقول
  Widget _buildInfoBox(String label, TextEditingController controller, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF6A0DAD)),
          SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: label,
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // دالة لبناء Switch
  Widget _buildSwitch(String label, bool value, Function(bool) onChanged,
      {required Color activeColor}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.white, fontSize: 18)),
          Switch(
            value: value,
            activeColor: Colors.white,
            activeTrackColor: activeColor,
            inactiveThumbColor: Colors.grey,
            onChanged: (val) => onChanged(val),
          ),
        ],
      ),
    );
  }

  // دالة لبناء Radio
  Widget _buildRadio(String title) {
    return RadioListTile(
      title: Text(title, style: TextStyle(color: Colors.white)),
      value: title,
      groupValue: _selectedOption,
      activeColor: Colors.white,
      onChanged: (String? value) {
        setState(() {
          _selectedOption = value;
        });
      },
    );
  }
}
