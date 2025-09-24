import 'package:event_management/constants/color.dart';
import 'package:event_management/widgets/reusable%20widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

class NewEventAdd extends StatefulWidget {
  final GlobalKey<FormState> formEventKey;

  const NewEventAdd({super.key, required this.formEventKey});

  @override
  State<NewEventAdd> createState() => _NewEventAddState();
}

class _NewEventAddState extends State<NewEventAdd> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController e_addName = TextEditingController();
  TextEditingController e_addDate = TextEditingController();
  TextEditingController e_addTime = TextEditingController();
  TextEditingController e_addLocation = TextEditingController();
  TextEditingController e_addDescriotion = TextEditingController();

  DateTime _selectedEventDate = DateTime.now();
  TimeOfDay _selectedEventTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        key: widget.formEventKey,
        children: [
          //Form Field : Event Name.
          TextFormField(
            controller: e_addName,
            decoration: InputDecoration(
              hint: Text(
                "Name",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: kLigtGreyColor,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: TextStyle(),
          ),

          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () async {
                  DateTime? value = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2025),
                    lastDate: DateTime(2030),
                  );
                  if (value != null) {
                    setState(() {
                      _selectedEventDate = value;
                      e_addDate.text = DateFormat.yMMMd().format(value);
                    });
                  }
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.symmetric(
                      horizontal: BorderSide(color: Colors.grey),
                      vertical: BorderSide(color: Colors.grey),
                    ),
                  
                  ),
                  child: Center(
                    child: Icon(
                      Icons.calendar_month_outlined,
                      size: 30,
                      color: kLigtGreyColor,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  controller: e_addDate,
                  readOnly: true,
                  decoration: InputDecoration(
                    hint: Text(
                      "Pick a Date",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: kLigtGreyColor,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: kLigtGreyColor)
                    ),
                  ),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: kLigtGreyColor,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10),

          //Time Picker for pick a Time to create an event.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () async {
                  TimeOfDay? value = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (value != null) {
                    _selectedEventTime = value;
                    e_addTime.text = value.format(context);
                  }
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.symmetric(
                      horizontal: BorderSide(color: Colors.grey),
                      vertical: BorderSide(color: Colors.grey),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.alarm_rounded,
                      size: 30,
                      color: kLigtGreyColor,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  controller: e_addTime,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: kMidBlueColor,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: kLigtGreyColor)
                    ),
                    hint: Text(
                      "Pick a Time",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: kLigtGreyColor,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10),

          //Form Field : Location
          TextFormField(
            controller: e_addLocation,
            decoration: InputDecoration(
              hint: Text(
                "Location",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: kLigtGreyColor,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: TextStyle(),
          ),

          SizedBox(height: 10),

          //Form Field : Description
          TextFormField(
            controller: e_addDescriotion,
            decoration: InputDecoration(
              hint: Text(
                "Description",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: kLigtGreyColor,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: TextStyle(),
          ),

          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: CustomButton(
                  buttonName: "Add",
                  buttonColor: kMidBlueColor,
                  nameColor: kMainAppColor,
                ),
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: CustomButton(
                  buttonName: "Cancel",
                  buttonColor: kMidBlueColor,
                  nameColor: kMainAppColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
