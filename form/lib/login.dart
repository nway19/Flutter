import 'package:flutter/material.dart';

void main(){
  runApp(Login());
}

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Login', 
            style: TextStyle(
              color: Colors.black,
              fontSize: 18
            )
          ),
          centerTitle: false,
          backgroundColor: Colors.orange,
        ),
        body: Center(
          child: Container(
            padding: EdgeInsets.fromLTRB(15, 30, 15, 15),
            child: Column(
              children: [
                Text('Welcome Back!',
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  margin:EdgeInsets.only(top: 25),
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black54,
                      width: 1
                    ),
                    borderRadius: BorderRadius.circular(5)
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text('Username'),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 25),  
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black54,
                      width: 1
                    ),
                    borderRadius: BorderRadius.circular(5)
                  ),                
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text('Password'),
                      suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.visibility_rounded))
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 25),
                  width: double.infinity,
                  height: 48,
                  alignment: Alignment.center,
                  padding:EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black54,
                      width: 1
                    ),
                    borderRadius: BorderRadius.circular(5)
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                   // underline: SizedBox(),
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(value:'Admin', child:  Text('Admin')),
                      DropdownMenuItem(value:'HR', child:  Text('HR'))
                    ], onChanged: (value){
                      
                    },
                    hint: Text('Role'),
                    )
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 10),
                  child: CheckboxListTile(
                    title: Text('I agree to the terms'),
                    controlAffinity: ListTileControlAffinity.leading,
                    horizontalTitleGap: 5,
                    contentPadding: EdgeInsets.zero,
                    value: false, 
                    onChanged: (value){}
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 10),
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: (){},
                    child: Text('Forget Password?')
                  ),
                ),
                Spacer(),
               
                ElevatedButton(
                  style:ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    minimumSize: Size.fromHeight(45),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(5),
                    )
                  ),
                  onPressed: (){},
                  child: Text('Login')
                ),
                
              ],
            ),
          ),
        )
      ),
    );
  }
}