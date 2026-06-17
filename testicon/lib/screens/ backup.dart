import 'package:flutter/material.dart';


class BackUp extends StatelessWidget {
  const BackUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text('Home'),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Text('This is BackUp.'),
      ),
    );
  }
}