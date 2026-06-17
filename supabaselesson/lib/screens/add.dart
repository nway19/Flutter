import 'package:flutter/material.dart';
import 'package:superbaselesson/screens/home.dart';
import '../models/task.dart';
import '../services/supabase_service.dart';

class Add extends StatefulWidget {
  final String? edit_id;
  const Add({
    super.key,
    required this.edit_id
  });
  
  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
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
                  onPressed: (){
                    if(widget.edit_id == null){
                      TaskService().addTask(tit_controller.text,des_controller.text);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:(context) {
                            return Home();
                          },
                        )
                      );
                    }else{
                      TaskService().updateTask(widget.edit_id.toString(), tit_controller.text, des_controller.text);
                    }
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