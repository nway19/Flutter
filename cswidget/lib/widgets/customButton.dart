import 'package:flutter/material.dart';

class CsButton extends StatelessWidget {
  final String btn_label;
  final VoidCallback? onClick;

  const CsButton({
    super.key, 
    required this.btn_label,
    required this.onClick
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (){
        onClick?.call();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,        
      ),
      child: Text(
        btn_label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight(500),
          color: Colors.black
        ),
      ),
    );
  }
}