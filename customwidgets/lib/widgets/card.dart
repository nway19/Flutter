import 'package:customwidgets/widgets/favourite.button.dart';
import 'package:customwidgets/widgets/like_button.dart';
import 'package:flutter/material.dart';

class Post_Card extends StatelessWidget {
  const Post_Card({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(12, 0, 0, 0),
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(0, 2)
          )
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                child: Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSA51Hk-IxsWTIv0ruG1KzaLkbulzIqG0Kk_Q&s',
                  width: 50,
                  height: 50,
                ),
              ),
              SizedBox(
                width: 15,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nway Zin',
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontSize: 12
                    ),
                  ),
                  Text(
                    '12/4/2026'
                  )
                ],
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            'This is title',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            'This is a paragraph',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.normal
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Image(
            image: NetworkImage(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDR8H0rgV-zmSodkT_erGjzA_VhfWE22Pg7Q&s'
            ),
            fit: BoxFit.cover,
            width: double.infinity,
            height: 350,
          ),
          SizedBox(
            height: 10
          ),
          Row(
            children: [
              FavouriteBtn(),
              SizedBox(
                width: 10,
              ),
              LikeBtn()
            ],
          )
        ],
      ),
    );
  }
}