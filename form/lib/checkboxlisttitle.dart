import 'package:flutter/material.dart';

void main(){
  runApp(Checkboxlisttitle());
}

class Checkboxlisttitle extends StatelessWidget {
  const Checkboxlisttitle({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('CheckBoxListTitle Lesson'),
          centerTitle: false,
        ),
        body: Center(
          child: CheckboxListTile(
            title: Text('I agree to terms and conditions'),
            value: false, 
            onChanged: (value){
              print('$value');
            })
        )
      )
    );
  }
}