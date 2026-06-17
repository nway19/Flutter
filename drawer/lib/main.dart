import 'package:flutter/material.dart';

void main(){
  runApp(BottomNavigation());
}

void tap(int index){
  if(index == 0){
    print("Home click");
  }else if(index == 1){
    print("About click");
  }else if(index == 2){
    print("Profile click");
  }else{
    print("jdjfoem");
  }
}

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Bottom Navigation'),
          centerTitle: false,
          backgroundColor: Colors.orange,
        ),
        body: Center(
          child: Text('Bottom Navigation lesson'),
        ),
        bottomNavigationBar: BottomNavigationBar(
          onTap:(index){
            tap(index);
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Home',
              
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.business_center),
              label: 'About'
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_box),
              label: 'Profile'
            )
          ],
        ),
      )

    );
  }
}