import 'package:flutter/material.dart';

void main(){
  runApp(FormApp());
}

class FormApp extends StatelessWidget {
  const FormApp({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController username = TextEditingController();
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Form'),
          centerTitle: false,
          backgroundColor: Colors.amber,
        ),
        body: Center(
          child: Container(
            padding: EdgeInsets.all(18),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: username,
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return 'Enter Username';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Type your name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    )
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(5)
                    )
                  ),
                  onPressed: (){
                    print(username.text);
                  }, 
                  child: Text('Save')                
                )
              ],
            ),
          )
        ),
      ),
    );
  }
}