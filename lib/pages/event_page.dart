import 'package:event_management/constants/color.dart';
import 'package:event_management/data/event_data.dart';
import 'package:event_management/models/event_model.dart';
import 'package:event_management/routes/router_names.dart';
import 'package:event_management/widgets/event_card_widget.dart';
import 'package:event_management/widgets/new_event_form.dart';
import 'package:event_management/widgets/reusable%20widgets/custom_button.dart';
import 'package:event_management/widgets/reusable%20widgets/dialog_box_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:multiselect/multiselect.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  final _formKey = GlobalKey<FormState>();
  final _formEventKey = GlobalKey<FormState>();

  List<String> eventsSelect = ["Tech", "Movie", "Art", "Music"];
  List<String> selectedEvents = [];

  @override
  Widget build(BuildContext context) {
    final eventList = EventData().events;
    
    return Scaffold(
      backgroundColor: kLightMidBlueColor,
      appBar: AppBar(     
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pushNamed(RouterNames().menuPage);
          },
          icon: Icon(Icons.arrow_back, size: 30, color: kMainAppColor),
        ),
        title: Text(
          "Events",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: kMainAppColor,
          ),
        ),
        backgroundColor: kLightMidBlueColor,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: [
            Container(
              //width: 400,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: DropDownMultiSelect(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: kWhitecolor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: kMainAppColor),
                  ),
                ),
                options: eventsSelect,
                selectedValues: selectedEvents,
                onChanged: (values) {
                  setState(() {
                    selectedEvents = values;
                  });
                },
                whenEmpty: "Select Event",
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: eventList.length,
                itemBuilder: (context, index) {
                  final eventsDetails = eventList[index];
                  return GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pushNamed(RouterNames().eventDetailPage,extra: eventsDetails);
                    },
                    child: EventCard(
                      eventTitle: eventsDetails.eventName,
                      eventDate: eventsDetails.eventDate,
                      eventTime: eventsDetails.eventTime,
                      eventLocation: eventsDetails.eventLocation,
                      eventDescription: eventsDetails.eventDes,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: kMainAppColor,
        child: Center(
          child: Icon(Icons.add, size: 30, color: kMainBlackColor, weight: 800),
        ),
        onPressed: () {
          showDialog(           
            context: context,
            builder: (context) {
              return Dialog(
                backgroundColor: kLightMidBlueColor,
                child: SizedBox(
                  width: 550,
                  height: 475, // Set your desired height
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Text(
                              "Add new Event",
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.w600,
                                color: kLigtGreyColor,
                              ),
                            ),
                            SizedBox(height: 10),
                            // Form : Add New Event.
                            NewEventAdd(formEventKey: _formEventKey,),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
