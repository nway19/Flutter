import 'package:flutter/material.dart';

class CsCategory extends StatelessWidget {
  final String icon_url;
  final String cat_name;
  final VoidCallback onClick;
  const CsCategory({
    super.key,
    required this.cat_name,
    required this.icon_url,
    required this.onClick
    });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 5,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.transparent
        ),
        child: Column(
          children: [
            Image.network(
              icon_url,
              width: 100,
              height: 100,
            ),
            SizedBox(
              height: 8
            ),
            Text(
              cat_name,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold
              ),
            )
          ],
        ),
      ),
    );
  }
}