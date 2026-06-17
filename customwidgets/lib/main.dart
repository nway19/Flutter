import 'package:flutter/material.dart';
import './screens/profile.dart';

void main(){
  runApp(Home());
}




class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Profile()
    );
  }
}