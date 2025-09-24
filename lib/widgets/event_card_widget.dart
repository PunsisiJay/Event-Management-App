import 'package:event_management/constants/color.dart';
import 'package:flutter/material.dart';

class EventCard extends StatefulWidget {
  final String eventTitle;
  final DateTime eventDate;
  final String eventTime;
  final String eventLocation;
  final String eventDescription;

  const EventCard({
    super.key, 
    required this.eventTitle, 
    required this.eventDate, 
    required this.eventTime, 
    required this.eventLocation, 
    required this.eventDescription
  });

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        width: 420,
        //height: 250,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: kMidBlueColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.eventTitle,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    color: kWhitecolor,
                  ),
                ),
                Icon(Icons.event, size: 30, color: kWhitecolor,)
              ],
            ),

            SizedBox(
              height: 10,
            ),

            Text("Date : ${widget.eventDate.toString()}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: kMainAppColor),),
            SizedBox(
              height: 5.5,
            ),
            Text("Time : ${widget.eventTime.toString()}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: kMainAppColor),),
            SizedBox(
              height: 5.5,
            ),
            Text("Location : ${widget.eventLocation}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: kMainAppColor),),
            SizedBox(
              height: 5.5,
            ),
            Text("Description : ${ widget.eventDescription}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: kMainAppColor),)
          ],
        ),
      ),
    );
  }
}
