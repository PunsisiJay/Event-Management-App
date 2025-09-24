import 'package:event_management/models/event_model.dart';

class EventData {

  final List<EventModel> events = [
    EventModel(
      eventName: "Handawaka Consert", 
      eventDate: DateTime(2025, 09, 20), 
      eventTime: "8.30 am - 12.30 pm", 
      eventLocation: "WTC", 
      eventDes: "Handawaka music consert will be held on 20th September in WTC"),

      EventModel(
        eventName: "Lyanado Art Exchibition", 
        eventDate: DateTime(2025, 09, 24), 
        eventTime: "1.00 pm to 6.00 pm", 
        eventLocation: "Viharamahadevi Park", 
        eventDes: "This Art Exchibition music consert will be held on 24th September in Viharamahadevi Park"),

      EventModel(
        eventName: "Conjuring Last Rites", 
        eventDate: DateTime(2025, 10, 31), 
        eventTime: "1.30 pm - 3.30 pm", 
        eventLocation: "Collpitey Scope Cinema", 
        eventDes: "Horror movies is Conjuring 1st Show."
      ),
  ];
}
