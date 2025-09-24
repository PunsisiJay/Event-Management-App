import 'package:event_management/constants/color.dart';
import 'package:event_management/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ElevatedButtonWidget extends StatefulWidget {
  final String buttonName;
  final Function elevatedMethod;

  const ElevatedButtonWidget({
    super.key, 
    required this.buttonName,
    required this.elevatedMethod,
    });

  @override
  State<ElevatedButtonWidget> createState() => _ElevatedButtonWidgetState();
}

class _ElevatedButtonWidgetState extends State<ElevatedButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
              width: 175,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  widget.elevatedMethod;
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kMainAppColor,
                  foregroundColor: kMainBlackColor,
                  //minimumSize: Size(50, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(kDefaultPadding),
                  child: Row(
                    children: [
                      Icon(Icons.event, size: 20,),
                      SizedBox(
                        width: 20,
                      ),
                      Text(
                        widget.buttonName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          //color: kMainAppColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
  }
}