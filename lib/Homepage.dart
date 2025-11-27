import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home,size: 30,color: Colors.grey,),
          SizedBox(height: 16,),
          Text('الصفحة الرئيسية',style: TextStyle(fontSize: 24,color: Colors.grey),)
        ],
      ),
    );
  }
}