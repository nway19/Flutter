import 'package:flutter/material.dart';

class SocialCard extends StatelessWidget {
  const SocialCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: EdgeInsets.all(5),
      margin: EdgeInsets.symmetric(
        vertical: 12
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(0, 3)
          )
        ]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: (){}, 
            icon: Icon(
              Icons.facebook,
              size: 20,
              color: Colors.blue,
            ),
            
          ),
          IconButton(
            onPressed: (){},
            icon: Icon(
              Icons.mail,
              size: 20,
              color: const Color.fromARGB(255, 3, 241, 63),
            )
          ),
          IconButton(
            onPressed: (){},
            icon: Icon(
              Icons.telegram,
              size: 20,
              color: Colors.blue,
            )
          ),
          IconButton(
            onPressed: (){},
            icon: Icon(
              Icons.wechat,
              size: 20,
              color: const Color.fromARGB(255, 49, 239, 1),
            )
          ),
        ],
      ),
    );
  }
}