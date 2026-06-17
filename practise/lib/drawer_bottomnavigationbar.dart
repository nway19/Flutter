import 'package:flutter/material.dart';
import 'screens/setting.dart';
import 'screens/cart.dart';
void main(){
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}


class Home extends StatefulWidget {
  const Home({super.key} );

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController username = TextEditingController();
  String ? selectedoption;
  bool checked = false;
  int curentindex = 0;

  final List<Widget> pages=[
    Center(child: Text('Home'),),
    Cart()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        centerTitle: false,
        title: Text('Home')
      ),
      body: pages[curentindex],
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(child: Text('Header of Drawer')),
            ListTile(
              title: Text('setting'),
              leading: Icon(Icons.settings),
              onTap: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (_) => Setting())
                );
              },
            )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: curentindex,
        onTap: (index) {
          setState(() {
              curentindex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_travel_outlined),
            label: 'Cart'
          ),        ]
        
      
      ),
      

    );
  }
}