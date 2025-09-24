import 'package:event_management/constants/color.dart';
import 'package:event_management/routes/router_names.dart';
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
      backgroundColor: kMidBlueColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              "Badgger",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: kMainAppColor,
                fontFamily: "Inter",
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: 175,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                //GoRouter.of(context).go("/login");
                GoRouter.of(context).pushNamed(RouterNames().menuPage);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kMainAppColor, 
                foregroundColor: kMidBlueColor,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50)
                ),
              ),
              child: Text(
                "Next",
                style: TextStyle(
                  fontFamily: "Inter",
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  //color: kMainBlackColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
