import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar:AppBar(
          title: Text("Image lesson"),
          backgroundColor: Colors.amberAccent,

          ),
        body: Center(
          child: Image.asset('assets/images/grass.jpg',
          width: 200,
          height: 200,
          ),
          ),
        )
      );
  }
}
