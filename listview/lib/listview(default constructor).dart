import 'package:flutter/material.dart';

void main(){
  runApp(listview());
}

class listview extends StatelessWidget {
  const listview({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          
          title: Text('Listview Lesson'),
          backgroundColor: Colors.orange,
        ),
        body: ListView(
          children: [
            ListTile(
              title: Text('WDD'),
              leading: Icon(Icons.star_border),
            ),
            ListTile(
              title: Text('Laravel Vue'),
              leading: Icon(Icons.star_border),
            ),ListTile(
              title: Text('MERN'),
              leading: Icon(Icons.star_border),
            )
          ],
        )
      )
    );
  }
}