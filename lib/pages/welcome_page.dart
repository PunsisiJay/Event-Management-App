import 'package:event_management/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMainBlackColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              "Welcome Badgger",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: kMainAppColor,
                fontFamily: "Inter",
              ),
            ),
          ),
         
         ElevatedButton(
          onPressed: () {
            GoRouter.of(context).go("/login");
          }, 
          child: Text("Next", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: kMainAppColor),))
          
        ],
      ),
    );
  }
}
