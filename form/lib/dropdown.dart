import 'package:flutter/material.dart';

void main(){
  runApp(DropDown());
}

class DropDown extends StatelessWidget {
  const DropDown({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Dropdown Lesson'),
          centerTitle: false,
          backgroundColor: Colors.deepOrange.shade100
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: DropdownButton<String>(
                items: [
                  DropdownMenuItem(value:'Flutter',child: Text('Flutter')),
                  DropdownMenuItem(value:'Dart',child: Text('Dart')),
                  DropdownMenuItem(value:'React',child: Text('React')),
                ],
                onChanged: (value){
                  print("Selected Value: $value");
                },
                hint: Text('Select a framework'),
                
              )
            )
          ],
        ),
      )
    );
  }
}