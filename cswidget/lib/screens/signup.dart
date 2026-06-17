import 'package:cswidget/screens/home.dart';
import 'package:cswidget/screens/login.dart';
import 'package:cswidget/widgets/customButton.dart';
import 'package:cswidget/widgets/customCheckbox.dart';
import 'package:cswidget/widgets/customTextFormField.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              // padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.shade900,            
              ),
            ),

            Positioned(
              top: -230,
              left: -10,
              child: CircleAvatar(
                backgroundImage: NetworkImage('https://cdn.pixabay.com/photo/2024/07/17/20/51/tomato-8902524_1280.png'),
                radius: 200,
              )
            ),

            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 160,
                    ),
                    Text(
                      'Hello, Sign Up!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    CsTextFormField(
                      hint_txt: 'Username', 
                      suffix_icon: null,
                      
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    CsTextFormField(
                      hint_txt: 'Phone Number', 
                      suffix_icon: null,
                      
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    CsTextFormField(
                      hint_txt: 'Password', 
                      suffix_icon: Icon(Icons.visibility_rounded, size: 14),
                      
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    
                    CsCheckBox(cb_title: 'Remember me'),
                        
                    SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: CsButton(
                        onClick: (){
                          Navigator.push(
                            context, 
                            MaterialPageRoute(
                              builder: (context){
                                return HomePage();
                              }
                            )
                          );
                        },
                        btn_label: 'Sign Up',
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Center(
                      child: TextButton(
                      onPressed: (){
                        Navigator.push(
                          context, 
                          MaterialPageRoute(
                            builder: (context) {
                              return LoginPage();
                            },
                          )
                        );
                      }, 
                      child: Text(
                        "Already have an account? Login!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      )
                    ),
                    )
                  ],
                ),
              )
            )
          ],
        ),
    );
  }
}