import 'package:event_management/pages/welcome_page.dart';
import 'package:event_management/routes/routers.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(EventManagement());
}

class EventManagement extends StatelessWidget {
  const EventManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: RouterClass().router,
    );
    //MaterialApp(
    //   title: "Event Management",
    //   debugShowCheckedModeBanner: false,
    //   theme: ThemeData(
    //     fontFamily: "Inter",
    //   ),
    //   home: WelcomePage(),    
    // );
  }
}