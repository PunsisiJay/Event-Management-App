//import 'dart:ffi';
import 'package:event_management/constants/color.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatefulWidget {
  final String buttonName;
  final Color buttonColor;
  final Color nameColor;

  const CustomButton({
    super.key,
    required this.buttonName,
    required this.buttonColor, 
    required this.nameColor, 
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      //width: 200,
      //height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: widget.buttonColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Center(
          child: Text(
            widget.buttonName,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: widget.nameColor,
            ),
          ),
        ),
      ),
    );
  }
}
