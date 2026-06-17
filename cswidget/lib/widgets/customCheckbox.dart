import 'package:flutter/material.dart';

class CsCheckBox extends StatelessWidget {
  final String cb_title;
  // final bool cb_value;
  // final Function(bool ?) on_changed;
  const CsCheckBox({
    super.key,
    required this.cb_title,
    // required this.cb_value,
    // required this.on_changed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Checkbox(
          side: BorderSide(
            width: 0.8,
            color: Colors.white70
          ),
          value: false, 
          onChanged: (value){

          }
        ),
        SizedBox(
          width: 3,
        ),
        Text(
          cb_title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 12
          ),
        )
      ],
    );
  }
}