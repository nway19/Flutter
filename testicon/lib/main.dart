import 'package:flutter/material.dart';
import 'package:testicon/screens/%20backup.dart';
import 'package:testicon/screens/addtocart.dart';
import 'package:testicon/screens/customer.dart';
import 'package:testicon/screens/home.dart';
import 'package:testicon/screens/orderhistory.dart';
import 'package:testicon/screens/orderdetail.dart';
import 'package:testicon/screens/ordersummary.dart';
import 'package:testicon/screens/product.dart';
import 'components/bottomnavbarcus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
      //initialRoute: '/home',
      // routes: {
      //   '/home': (context) => Home(),
      //   '/customer': (context) => Customer(),
      //   '/backup': (context) => BackUp(),
      //   '/product': (context) => Product(),
      //   '/order': (context) => Order(),
      // },

      routes: {
        '/home' : (context)=> const Home(),
        '/product' : (context) => const Product(),
        '/customer' : (context)=> const Customer(),
        '/order' : (context) => const Order(),
        '/backup': (context)=> const BackUp(),
        '/addtocart': (context) => const AddToCart(),
        '/orderdetail': (context)=> const OrderDetail(),
        '/ordersummary': (context)=> const Ordersummary()
      }

    );
  }
}


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens =  const [
    Home(),
    Product(),
    Customer(),
    Order(),
    BackUp(),
    AddToCart(),
    OrderDetail()
  ];

  void onTapped(int index){
    setState(() {
      currentIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavCustom(
        currentIndex: currentIndex ,
        onTap: onTapped,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.pushNamed(context, '/addtocart');
        },
        child: Icon(Icons.shopping_cart, color: Colors.orange, size: 16.0,)
      ),
    );
  }
}
