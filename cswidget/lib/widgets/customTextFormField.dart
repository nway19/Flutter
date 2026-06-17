import 'package:flutter/material.dart';

class CsTextFormField extends StatelessWidget {
  final String hint_txt;
  final Widget? suffix_icon;
  const CsTextFormField({
    super.key, 
    required this.hint_txt,
    required this.suffix_icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.transparent
          ),
          borderRadius: BorderRadius.circular(20)
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.transparent
          ),
          borderRadius: BorderRadius.circular(20)
        ),
        hint: Text(
          hint_txt,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14
          ),
        ),
        suffixIcon: suffix_icon
      ),
    );
  }
}
