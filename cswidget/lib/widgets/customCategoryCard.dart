import 'package:flutter/material.dart';

class CsCategoryCard extends StatelessWidget {
  final String img_url;
  final String name;
  final VoidCallback ? onClick;
  const CsCategoryCard({
    super.key,
    required this.img_url,
    required this.name,
    required this.onClick
    
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        onClick?.call();
      },
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(
              bottom: 20
            ),
            child: Image.network(
              img_url,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover
            ),
          ),
          Positioned(
            top: 20,
            left: 20,
            child: Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white
              ),
            )
          ),
        ],
      ),
    );
  }
}