import 'package:flutter/material.dart';

void main(){
  runApp(listviewseparated());
}

class listviewseparated extends StatelessWidget {
  const listviewseparated({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          
          title: Text('Listview Builder Lesson'),
          backgroundColor: Colors.orange,
        ),
        body: ListView.separated(
          itemCount: 20,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text('title $index'),
              leading: Icon(Icons.star),
              onTap: () {
                print('click');
              },
            );
          },
          separatorBuilder: (context, index) {
            return Divider(
              color: Colors.red
            );
          },
          
        )
      )
    );
  }
}