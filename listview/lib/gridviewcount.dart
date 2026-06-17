
import 'package:flutter/material.dart';

void main(){
  runApp(gridview());
}

class gridview extends StatelessWidget {
  const gridview({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Listview Builder Lesson'),
          backgroundColor: Colors.orange,
        ),
        body: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 8.0,
          crossAxisSpacing: 8.0,
          padding: EdgeInsets.all(8.0),
          children: [
            Container(
              color: Colors.blue,
              alignment: Alignment.center,
              child: Text('Blue'),
            ),
            Container(
              color: Colors.red,
              alignment: Alignment.center,
              child: Text('Red'),
            ),
            Container(
              color: Colors.green,
              alignment: Alignment.center,
              child: Text('Green'),
            ),
            Container(
              color: Colors.yellow,
              alignment: Alignment.center,
              child: Text('Yellow'),
            ),
          ],

        )
      )
    );
  }
}