import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
              title: Text('CV')
          ),
          body: Column(
            children: [
              Container(),
              Divider(),
              Container(

                width: double.infinity,
                color: Colors.grey,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,


                      backgroundImage: Image.asset('assets/images/a.jpg').image,
                    ),
                    Text('Aryam Adel'),



                    Divider(),

                    Row(

                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Email:'),

                        Text('sffdg@gmail.com')
                      ],
                    ),

                    Divider(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Phone number'),

                        Text('777127891')
                      ],
                    )

                  ],
                ),
              ),

              Divider(),
              Container(
                color: Colors.grey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Skils',textAlign: TextAlign.center,),
                    Divider(),
                    Text('1-Use Combuter'),
                    Text('2-Communication'),
                    Text('3-Speak English'),

                    Text('Academic Qualification',textAlign: TextAlign.center,),
                    Divider(),

                    Text('Bachelor of information technolgy'),
                    Text('Bachelor of information technolgy'),
                    Text('Bachelor of information technolgy'),

                  ],
                ),
              )
            ],
          )
      ),

    );
  }
}