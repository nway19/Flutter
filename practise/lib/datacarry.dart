import 'package:flutter/material.dart';
import 'screens/second.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {

  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController username = TextEditingController();
  String ? selectedoption;
  bool checked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        centerTitle: false,
        title: Text('Home')
      ),
      body: Center(
        child:Container(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextFormField(
                controller: username,
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Enter your name';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  label: Text('Enter Name'),
                  prefixText: 'prefix',
                  suffixIcon: Icon(Icons.home_outlined),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.red,
                      style: BorderStyle.solid,
                      width: 1.0
                    ),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                  contentPadding: EdgeInsets.zero,

                  hintText: 'hint'
                  
                ),
              ),
              SizedBox(
                width: double.infinity,
                
                child: 
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.red,
                          style: BorderStyle.solid,
                          width: 1.0
                        ),
                        borderRadius: BorderRadius.circular(50.0),
                        
                      ),
                      contentPadding: EdgeInsets.zero,
                      
                    ),
                    hint: Text('hint'),
                    items: [
                      DropdownMenuItem(value: 'option1',child: Text('Option 1')),
                      DropdownMenuItem(value: 'option2',child: Text('Option 2')),
                      DropdownMenuItem(value: 'option3',child: Text('Option 3')),

                    ], 
                    onChanged: (value){
                      setState(() {
                        selectedoption = value;
                      });
                    }
                  
                )
              ),
              CheckboxListTile(
                value: checked,
                title: Text('checkbox'),
                titleAlignment: ListTileTitleAlignment.center,
                controlAffinity: ListTileControlAffinity.leading,
                horizontalTitleGap: 5,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: Colors.red,
                      style: BorderStyle.solid,
                      width: 1.0
                    ),
                  borderRadius: BorderRadius.circular(50.0),
                  
                ),
                contentPadding: EdgeInsets.zero,
                onChanged: (value){
                 setState(() {
                   checked = value!;
                 });
                }
              ),
              ElevatedButton(
                style:ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(30.0),
                    side: BorderSide(

                    )
                  ),
                  backgroundColor: Colors.black,
                  minimumSize: Size(double.infinity, 40)
                ),
                onPressed: (){
                  Navigator.push(context,
                   MaterialPageRoute(
                    builder: (context)=> second(
                     formData: username.text,
                     dropdownValue: selectedoption ?? '',
                     checkboxValue: checked,
                   ))
                  );
                }, 
                child: Text('Click me')
              ),
              
            ],
          ),
        )
      )
      

    );
  }
}