import 'package:event_management/constants/color.dart';
import 'package:flutter/material.dart';

class AddNewEvent extends StatefulWidget {
  const AddNewEvent({super.key});

  @override
  State<AddNewEvent> createState() => _AddNewEventState();
}

class _AddNewEventState extends State<AddNewEvent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 100,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: kLigtGreyColor),
      // child: Column(
      //   children: [

      //   ],
      
    );
  }
}