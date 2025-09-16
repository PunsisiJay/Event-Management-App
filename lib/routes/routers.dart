import 'package:event_management/constants/color.dart';
import 'package:event_management/pages/login_page.dart';
import 'package:event_management/pages/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RouterClass {
  final router = GoRouter(
    //Create initial location as a Welcome page.
    initialLocation: "/",
    //Error page.
    errorPageBuilder: (context, state) {
      return MaterialPage(
        child: Scaffold(
          body: Center(
            child: Text(
              "This page is not found",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: kMainBlackColor,
              ),
            ),
          ),
        ),
      );
    },
    routes: [
      //Routes for welcome page.
      GoRoute(
        name: "welcome",
        path: "/",
        builder: (context, state) {
          return WelcomePage();
        },
      ),

      //Routes for Login page.
      GoRoute(
        name: "login",
        path: "/login",
        builder: (context, state) {
          return LoginPage();
        },
        ),
    ],
  );
}
