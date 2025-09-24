import 'package:event_management/constants/color.dart';
import 'package:event_management/models/event_model.dart';
import 'package:event_management/routes/router_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EventDetails extends StatefulWidget {
  final EventModel events;

  const EventDetails({super.key, required this.events});

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMidBlueColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pushNamed(RouterNames().eventPage);
          },
          icon: Icon(Icons.arrow_back, size: 30, color: kWhitecolor),
        ),
        //Title of Event
        title: Text(
          widget.events.eventName,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: kMainAppColor,
          ),
        ),
        backgroundColor: kMidBlueColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Center(
            //   child: Text(
            //     widget.events.eventName,
            //     style: TextStyle(
            //       fontSize: 30,
            //       fontWeight: FontWeight.bold,
            //       color: kMainAppColor,
            //     ),
            //   ),
            // ),
            SizedBox(height: 20),

            //Date of Event
            Text(
              "Date : ${widget.events.eventDate.toString()}",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: kLigtGreyColor,
              ),
            ),
            SizedBox(height: 15),
            //Time of Event
            Text(
              "Time : ${widget.events.eventTime}",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: kLigtGreyColor,
              ),
            ),
            //Location of Event
            SizedBox(height: 15),
            Text(
              "Location : ${widget.events.eventLocation.toString()}",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: kLigtGreyColor,
              ),
            ),
            SizedBox(height: 15),
            //Description of Event
            Text(
              "Description: ${widget.events.eventDes.toString()}",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: kLigtGreyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
