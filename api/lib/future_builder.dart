import 'package:flutter/material.dart';
import './models/user.dart';
import 'package:api/services/api_service.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test API'),
        backgroundColor: Colors.orange,
        centerTitle: false,
      ),
      // body: ListView.builder(
      //   itemCount: 10,
      //   itemBuilder: (context, index) {
      //     return ListTile(
      //       title: Text('item $index'),
      //       subtitle: Text('This is subtite'),
      //       leading: Image.network('https://images.unsplash.com/photo-1529665253569-6d01c0eaf7b6?q=80&w=1685&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'),
      //     );
      //   },
        
      body: FutureBuilder <List<User>>(
        future: getGitHubUsers(), 
        builder: (context, snapshot){
          if(snapshot.connectionState==ConnectionState.waiting){
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if(snapshot.hasError){
            return  Center(
              child: Text("Error: ${snapshot.error}"),
            );
          }
          final users = snapshot.data ?? [];

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                title: Text('Name: ${user.login}'),
                subtitle: Text('Profile: ${user.html_url}'),
                leading: Image.network(user.avatar_url),
              );
            },
          );

        }
      )
    );
  }
}