import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // print(size);
    final fontColor = size.width < 600 ? Colors.red : Colors.blue;
    final bgColor = size.width <600 ? Colors.yellow: Colors.green;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Responsive Lesson',
            style: TextStyle(
              color: Colors.white
            ),
          ),
          centerTitle: false,
          backgroundColor: Colors.deepOrange,
        ),
        body: Center(
          child: Text(
            'Responsive Lesson',
            style: TextStyle(
              color: fontColor,
              backgroundColor: bgColor,
              fontSize: 24,
            ),
          ),
        )
      )
    );
  }
}