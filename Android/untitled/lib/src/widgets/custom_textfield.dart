import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final bool isPassword;

  const CustomTextfield({
    required this.hint,
    required this.controller,
    this.isPassword = false
  });
  @override
  Widget build(BuildContext context) {
   return TextField(
     controller: controller,
     obscureText: isPassword,
     decoration: InputDecoration(
       hintText: hint,
       border: OutlineInputBorder()
     ),
   );
  }

}