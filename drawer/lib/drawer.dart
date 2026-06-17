import 'package:flutter/material.dart';

void main(){
  runApp(DrawerApp());
}

class DrawerApp extends StatelessWidget {
  const DrawerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('DrawerMenuLesson'),
          centerTitle: false,
          backgroundColor: Colors.green,
        ),
        body: Center(
          child: Text('This is drawer menu lesson'),
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  //color: Colors.blue
                ),
                child: Image.network('https://cdn.pixabay.com/photo/2015/04/19/08/32/flower-729510_1280.jpg',
                  fit: BoxFit.cover
                )
              
              ),
              ListTile(
                title: Text('About Developer'),
                leading: Icon(Icons.account_circle),
                onTap: (){
                  
                },
              ),
              ListTile(
                title: Text('Contact Us'),
                leading: Icon(Icons.contact_page),
                onTap: (){

                },
              ),
              ListTile(
                title: Text('Privacy Policy'),
                leading: Icon(Icons.privacy_tip),
                onTap: () {
                  
                }
              ),
              Spacer(),
              
              Text('Moijafwoif jwo')
            ],
            
          )
          
        ),
      ),

    );
  }
}