import 'package:flutter/material.dart';

class Edit extends StatefulWidget {
  // final String title;
  // final String description;
  const Edit({
    super.key,
    // required this.title,
    // required this.description
  });

  @override
  State<Edit> createState() => _EditState();
}

class _EditState extends State<Edit> {
  final TextEditingController text_controller = TextEditingController();
  final TextEditingController des_controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Text'),
        centerTitle: false,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Form(
          child: Column(
            children: [
              TextFormField(
                controller: text_controller,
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
                    print(text_controller.text);
                    print(des_controller.text);
                  }, 
                  child: Text('Create')
                ),
              )
            ],
          )
        ),
      )
    );
  }
}