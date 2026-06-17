import 'package:flutter/material.dart';

void main(){
  runApp(Home());
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Children'),
          backgroundColor: Colors.amber,
        ),
        body: Center(
          child: Row(
            //mainAxisAlignment: MainAxisAlignment.center,
            //crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                color: Colors.red
              ),
              // SizedBox(
              //   width: 100,
              // ),
              Spacer(),
              Container(
                width: 100,
                height: 100,
                color: Colors.blue
              )
              
            ],
            
          ),
        ),
      )
    );
  }
}