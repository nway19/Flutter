import 'package:flutter/material.dart';
import 'package:superbaselesson/screens/add.dart';
import '../models/task.dart';
import '../services/supabase_service.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TaskService taskService = TaskService();
  List<Task> tasks = [];

  Future<void> fetchtest() async{
    try{
      final data = await taskService.getTask();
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
                        builder:(context) => Add(
                          edit_id: tasks[index].id,
                        ),
                      )
                    );

                    
                  }else if(value == 'delete'){
                    TaskService().deleteTask(tasks[index].id);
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
                return Add(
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