import 'package:flutter/material.dart';

class Searchpage extends StatefulWidget {
  const Searchpage({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  TextEditingController _controller = TextEditingController();

  // بيانات الطلاب حسب التخصص
  List<Map<String, String>> students = [
    {"title": "طلاب هندسة", "count": "120"},
    {"title": "طلاب طب", "count": "80"},
    {"title": "طلاب تقنية معلومات", "count": "150"},
    {"title": "طلاب إدارة أعمال", "count": "95"},
    {"title": "طلاب محاسبة", "count": "60"},
    {"title": "طلاب علوم حاسوب", "count": "110"},
  ];

  String searchText = "";

  @override
  Widget build(BuildContext context) {
    // فلترة البيانات حسب البحث
    List<Map<String, String>> filteredStudents = students
        .where((item) =>
            item["title"]!.toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    return Column(
      children: [
        // مربع البحث
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: _controller,
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
            decoration: InputDecoration(
              hintText: "ابحث هنا...",
              filled: true,
              fillColor: Color(0xFFE9D5FF),
              prefixIcon: Icon(Icons.search, color: Color(0xFF6A0DAD)),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.close, color: Color(0xFF6A0DAD)),
                      onPressed: () {
                        _controller.clear();
                        setState(() {
                          searchText = "";
                        });
                      },
                    )
                  : null,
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

        // ListView مع ListTile
        Expanded(
          child: filteredStudents.isEmpty
              ? Center(
                  child: Text(
                    'لا توجد نتائج',
                    style: TextStyle(color: Colors.black54, fontSize: 18),
                  ),
                )
              : ListView.builder(
                  itemCount: filteredStudents.length,
                  itemBuilder: (context, index) {
                    final item = filteredStudents[index];
                    return ListTile(
                      leading: Icon(Icons.group, color: Color.fromARGB(255, 242, 242, 243)),
                      title: Text(
                        item["title"]!,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 235, 221, 245)),
                      ),
                      subtitle: Text(
                        "عدد الطلاب: ${item["count"]}",
                        style: TextStyle(color: const Color.fromARGB(137, 255, 255, 255)),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
