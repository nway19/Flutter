import 'package:flutter/material.dart';

class BottomNavCustom extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  const BottomNavCustom({
    super.key,
    required this.currentIndex,
    required this.onTap 
  
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap:(index) => onTap(index),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            
          ),
          BottomNavigationBarItem(
            
            icon: Icon(Icons.pages),
            label: 'Product'
          ),
          BottomNavigationBarItem(
            
            icon: Icon(Icons.account_box_rounded),
            label: 'Customer'
          ),
          BottomNavigationBarItem(
            
            icon: Icon(Icons.receipt),
            label: 'Order'
          ),
          
          BottomNavigationBarItem(
            
            icon: Icon(Icons.add_box),
            label: 'Backup'
          )
        ],
      );
  }
}