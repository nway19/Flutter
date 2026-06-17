import 'package:flutter/material.dart';

class LikeBtn extends StatelessWidget {
  const LikeBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (){},
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.thumb_up),
          SizedBox(
            width: 10,
          ),
          Text('Like')
        ],
      ),
    );
  }
}