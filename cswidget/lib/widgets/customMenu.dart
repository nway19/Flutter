
import 'package:flutter/material.dart';

class CsMenuCard extends StatelessWidget {
  final String img_url;
  final VoidCallback? onClick;
  final double price;
  final String name;
  
  const CsMenuCard({
    super.key,
    required this.img_url,
    required this.onClick,
    required this.name,
    required this.price
    
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onClick?.call();
      },
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
          side: BorderSide(
            width: 0.4,
            color: Colors.grey,
            style: BorderStyle.solid,
          ),
        ),
        elevation: 6,
        shadowColor: Colors.grey.shade700,
        clipBehavior: Clip.antiAlias,
        child: Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                img_url,
                width: double.infinity,
                height: 130,
                fit: BoxFit.cover
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 8
                ),
                child: Text(
                  name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(8,5,8,8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        price.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade900
                        ),
                      ),
                      IconButton(
                        padding: EdgeInsets.all(0),
                        constraints: BoxConstraints(),
                        style: ButtonStyle(
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap
                        ),
                        onPressed: (){}, 
                        icon: Icon(Icons.shopping_cart_checkout_outlined,size:16,color:Colors.red.shade900)
                      )
                    ],
                  ),
                )
              )

            ],
          )
        ),
      )
    );
  }
}