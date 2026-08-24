import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget{
  final String text;
  final VoidCallback onTap;

  const CustomButton({
    required this.text,
    required this.onTap
  });
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onTap,
        child: Text(text),
      style: ElevatedButton.styleFrom(
        maximumSize: Size(double.infinity,50),
      ),
    );
  }
}