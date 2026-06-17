import 'package:flutter/material.dart';

void main(){
  runApp(Gridviewbuilder());
}

class Gridviewbuilder extends StatelessWidget {
  const Gridviewbuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Listview Builder Lesson'),
          backgroundColor: Colors.green,
        ),
        body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,
            childAspectRatio: 1.2
          ), 
          itemCount: 10,
          itemBuilder: (context, index) {
            return Container(
              color: Colors.orange,
              alignment: Alignment.center,
              padding: EdgeInsets.all(3),
              child: Text('Item $index'),

            );
          },
        )
      )
    );
  }
}