import 'package:flutter/material.dart';

class CsBNav extends StatelessWidget {
  final Function(int) onClick;
  final int index_no;
  const CsBNav({
    super.key,
    required this.index_no,
    required this.onClick
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
        color: Colors.white,
        height: 60,
        shadowColor: Colors.red.shade200,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: (){
                onClick(0);
              }, 
              icon: Icon(Icons.home,size:18,color: index_no==0 ? Colors.red.shade900 : Colors.grey.shade700)
            ),
            IconButton(
              onPressed: (){
                onClick(1);
              }, 
              icon: Icon(Icons.dining_sharp,size:18,color: index_no==1 ? Colors.red.shade900 : Colors.grey.shade700)
            ),
            IconButton(
              onPressed: (){
                onClick(2);
              }, 
              icon: Icon(Icons.shopping_cart,size:18,color: index_no==2 ? Colors.red.shade900 : Colors.grey.shade700)
            ),
            IconButton(
              onPressed: (){
                onClick(3);
              }, 
              icon: Icon(Icons.person_3,size:18,color: index_no==3 ? Colors.red.shade900 : Colors.grey.shade700)
            )
          ],
        ),
      
    );
        
  }
}