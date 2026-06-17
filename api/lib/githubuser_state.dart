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
  List <User> ? users;
  bool isloading  = true;
  String ? error;

 @override
  void initState(){
     super.initState(); //important
    LoadUsers();
  }

  Future<void> LoadUsers() async{
    setState(() {
      isloading = true;
    });
    try{
      users = await getGitHubUsers();
      error = null;
    }catch(e){
      error = e.toString();
    }finally{
      setState(() {
        isloading = false;
      });
    }
  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Test API'),
        backgroundColor: Colors.orange,
        centerTitle: false,
      ),
      body: isloading
            ? const Center(
              child: CircularProgressIndicator(),
            ): error != null ? Center(
              child: Text('$error'),
            ): (users ?.isEmpty ?? true) ? Center(
              child: Text('User Not Found'),
            ):
            // ListView.builder(
            //   itemCount: users!.length,
            //   itemBuilder: (context, index) {
            //     final user = users![index];
            //     return ListTile(
            //       leading: CircleAvatar(
            //         backgroundImage: NetworkImage(user.avatar_url),
            //       ),
            //       title: Text(user.login),
            //       subtitle: Text(user.html_url),
            //     );
            //   },
            // )
            GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 8.0,
                  childAspectRatio: 1.2
                ), 
              itemCount: users!.length,
              itemBuilder: (context, index) {
                final user = users![index];
                return Container(
                    padding: EdgeInsets.all(50.0),
                    child: Column(
                    children: [
                      Image.network(user.avatar_url,),
                      Text(user.login),
                      Text(user.html_url)
                    ],
                  ),
                );
              },
            )

    );
  }
}