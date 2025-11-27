import 'package:flutter/material.dart';
import 'list.dart';

class listView extends StatelessWidget {
  listView({super.key});

  List<list> lists = [
    list('Home', 'This is Home', Icons.home),
    list('Setting', 'This is Setting', Icons.settings),
    list('About Me', 'About Me Page', Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],

      appBar: AppBar(
        backgroundColor: Colors.pink[300],
        title: Text('القائمة'),
        centerTitle: true,
        automaticallyImplyLeading: false, // إلغاء سهم الرجوع
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: lists.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.pink[100],
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    leading: Icon(
                      lists[index].icon,
                      color: Colors.pink[800],
                    ),
                    title: Text(
                      lists[index].titlie,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.pink[900],
                      ),
                    ),
                    subtitle: Text(
                      lists[index].subtitle,
                      style: TextStyle(color: Colors.pink[700]),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Delail(listt: lists[index]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          // زر الرجوع Back
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.pink[300],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "Back",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Delail extends StatelessWidget {
  final list listt;

  const Delail({
    super.key,
    required this.listt,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],

      appBar: AppBar(
        backgroundColor: Colors.pink[300],
        title: Text(listt.titlie),
        centerTitle: true,
        automaticallyImplyLeading: false, // إلغاء سهم الرجوع
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            listt.icon,
            size: 80,
            color: Colors.pink[700],
          ),
          SizedBox(height: 20),
          Text(
            listt.subtitle,
            style: TextStyle(
              fontSize: 20,
              color: Colors.pink[900],
            ),
          ),

          SizedBox(height: 40),

          // زر Back
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.pink[300],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "Back",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}