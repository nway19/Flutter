import 'package:cswidget/widgets/customButton.dart';
import 'package:cswidget/widgets/customCheckbox.dart';
import 'package:cswidget/widgets/customTextFormField.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
                      'Welcome Back, Login!',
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
                    Row(
                      children: [
                        CsCheckBox(cb_title: 'Remember me'),
                        Spacer(),
                        CsCheckBox(cb_title: 'Forget password'),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: CsButton(
                        onClick: (){

                        },
                        btn_label: 'Login',
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Center(
                      child: TextButton(
                      onPressed: (){
                        Navigator.pop(context);
                      }, 
                      child: Text(
                        "Don't have an account ? Sign up!",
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