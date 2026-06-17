import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:superbaselesson/screens/home.dart';


Future<void> main() async {
  await Supabase.initialize(
    url: 'https://nvlpbcsmmhsnxmqackzm.supabase.co',
    anonKey: 'sb_publishable_-e44DZTMzmDEU0wpQrd9hw_9cp4s2-H',
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // initialRoute: '/',
      // routes: {
      //   '/': (context)=> const Home(),
      //   '/add': (context)=> const Add()
      // },
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}