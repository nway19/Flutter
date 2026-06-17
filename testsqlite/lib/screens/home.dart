import 'package:flutter/material.dart';
import 'package:testsqlite/screens/add.dart';
import '../models/task.dart';
import '../db/database_helper.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Task> tasks = [];
  Future<void> fetchtest() async{
    try{
      final data = await DatabaseHelper.instance.getTasks();
      setState(() {
        tasks = data;
      });
    }catch(error){
      print("Error fetching tests: $error");
    }
  }
  @override

  void initState(){
    super.initState();
    fetchtest();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          padding: EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Test Manager'
              ),
              Icon(
                Icons.refresh,
                size: 20
              )
            ],
          ),
        ),
        
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(
                tasks[index].title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text(
                tasks[index].description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey
                ),
              ),
              trailing: PopupMenuButton(
                itemBuilder: (context) =>[
                  const PopupMenuItem(
                    value: 'edit',
                    child: Text('Edit')
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text('delete')
                  )
                ],
                onSelected: (value) {
                  if(value == 'edit'){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:(context) => AddPage(
                          edit_id: 1,
                        ),
                      )
                    );

                    
                  }else if(value == 'delete'){
                    
                  }
                },
              ),
            );
          },
        
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(
            context, 
            MaterialPageRoute(
              builder: (context) {
                return AddPage(
                  edit_id: null,
                );
              },
            )
          );
        },
        child: Icon(
          Icons.add,
        ),  
      ),
    );
  }
}