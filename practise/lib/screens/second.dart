import 'package:flutter/material.dart';

class second extends StatelessWidget {
  final String formData;
  final String dropdownValue;
  final bool checkboxValue;
  const second({
    super.key, 
    required this.formData,
    required this.checkboxValue,
    required this.dropdownValue
  });
  
  @override
  Widget build(BuildContext context) {
    return 
      Scaffold(
        appBar: AppBar(
          title: Text('second'),
          backgroundColor: Colors.orange,
          centerTitle: false,
        ),
        body: Row(
          children: [
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context);
              }, 
              child: Text('back')
            ),
             
            Text(formData),
            Text('$checkboxValue'),
            Text(dropdownValue)
            
          ],
        ),
    );
  }
}