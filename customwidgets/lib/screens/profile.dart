import 'package:customwidgets/widgets/card.dart';
import 'package:customwidgets/widgets/favourite.button.dart';
import 'package:customwidgets/widgets/like_button.dart';
import 'package:customwidgets/widgets/social_card.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Page'),

      ),

      body: SingleChildScrollView(
        child: Column(
            children: [
              Container(
                width: 200,
                height: 200,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  shape: BoxShape.circle,
                  image: DecorationImage(image: NetworkImage('https://cdn.pixabay.com/photo/2022/10/19/01/02/woman-7531315_1280.png')),
                ),
                
              ),
              Text('YHA computer',
                style: TextStyle(
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold,
                  fontSize: 18
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text('Eduction center',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FavouriteBtn(),
                  SizedBox(
                    width: 20,
                  ),
                  LikeBtn()

                ],
              ),
              SocialCard(),

              SizedBox(
                height: 20,
              ),
              Post_Card()
            ],

          ),
        )

    );
  }
}