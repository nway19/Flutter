import 'package:flutter/material.dart';

class CsSearchBox extends StatelessWidget {
  final String hint_txt;

  const CsSearchBox({super.key, required this.hint_txt});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search, size: 20, color: Colors.black,),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red.shade900
          ),
          borderRadius: BorderRadius.circular(20)
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red.shade900
          ),
          borderRadius: BorderRadius.circular(20)
        ),
        hint: Text(
          hint_txt,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14
          ),
        )
      ),
    );
  }
}