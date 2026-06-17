import 'package:flutter/material.dart';

void main(){
  runApp(listviewbuilder());
}

class listviewbuilder extends StatelessWidget {
  const listviewbuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          
          title: Text('Listview Builder Lesson'),
          backgroundColor: Colors.orange,
        ),
        body: ListView.builder(
          itemCount: 20,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text('Title $index'),
              leading: Icon(Icons.star),
              onTap: () {
                print("Click");
              },
            );
          },
        )
      )
    );
  }
}