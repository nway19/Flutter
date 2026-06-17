import 'package:flutter/material.dart';
import './widgets/button_ui.dart';
void main(){
  runApp(MyApp());
}

void clickbtn(){
  print("ButtonClick");
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Form Input lesson'),
          centerTitle: false,
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Container(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 30),
                child: TextField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text('Enter Your Name')
                        ),
                      )
               ),
               Container(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 30),
                child: TextField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text('Enter Your Password')
                        ),
                      )
               ),
               ElevatedButton(
                onPressed: (){
                  print("Button Click");
                }, child: Text("Login")
              
               ),
               IconButton(onPressed: (){
                  clickbtn();
                }, icon: Icon(Icons.login)
               ),
               ButtonUi()
            ],
          )
        ),
      ),

    );
  }
}



