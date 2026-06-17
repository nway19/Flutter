import 'package:flutter/material.dart';

class FavouriteBtn extends StatelessWidget {
  const FavouriteBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: (){}, 
      label: Text('Favourite'),
      icon: Icon(Icons.favorite_outline),
    );
  }
}