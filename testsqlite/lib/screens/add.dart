import 'package:flutter/material.dart';
import 'package:testsqlite/models/task.dart';
// import 'package:testsqlite/screens/home.dart';
import '../db/database_helper.dart';

class AddPage extends StatefulWidget {
  final int? edit_id;
  
  const AddPage({super.key,required this.edit_id});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final TextEditingController tit_controller = TextEditingController();
  final TextEditingController des_controller = TextEditingController(); 



  @override

  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.edit_id == null ? 'Add Page' : 'Edit Page'),
        centerTitle: false,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Form(
          child: Column(
            children: [
              TextFormField(
                controller: tit_controller,
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return "value is empty";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  label : Text('Title'),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.5,
                      color: Colors.grey
                    )
                  )
                ),
              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                controller: des_controller,
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return "value is empty";
                  }
                  return null;
                },
                // initialValue: TaskService().getTaskId(),
                decoration: InputDecoration(
                  label : Text('Description'),
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.5,
                      color: Colors.grey
                    )
                  )
                ),
              ),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ()  {
                    DatabaseHelper.instance.insertTask(
                      Task(
                        title: tit_controller.text, 
                        description: des_controller.text
                      )
                    );

                  }, 
                  child: Text(widget.edit_id == null ? 'Create' : 'Update')
                ),
              )
            ],
          )
        ),
      )
    );
  }
}