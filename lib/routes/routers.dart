import 'package:event_management/constants/color.dart';
import 'package:event_management/data/user_data.dart';
import 'package:event_management/models/event_model.dart';
import 'package:event_management/pages/event_details.dart';
import 'package:event_management/pages/event_page.dart';
import 'package:event_management/pages/login_page.dart';
import 'package:event_management/pages/menu_page.dart';
import 'package:event_management/pages/profile_page.dart';
import 'package:event_management/pages/setting_page.dart';
import 'package:event_management/pages/welcome_page.dart';
import 'package:event_management/routes/router_names.dart';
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
    
    //If user logged the system then show the menu page or if not redirect to the Login Page.
    // redirect: (context, state) {
    //   bool userLoggedIn = UserData.isUserLoggedIn;
    //   if(userLoggedIn){
    //     return "/menu";
    //   }else{
    //     return "/login";
    //   }
    // },
    
    routes: [
      //Routes for welcome page.
      GoRoute(
        name: RouterNames().welcomePage,
        //path: "/",
        path: "/",
        builder: (context, state) {
          return WelcomePage();
        },
      ),

      //Routes for Login page.
      GoRoute(
        name: RouterNames().loginPage,
        path: "/login",
        builder: (context, state) {
          return LoginPage();
        },
        ),

      //Routes for Menu Page
      GoRoute(
        name: RouterNames().menuPage,
        path: "/menu",
        builder: (context, state) {
          return MenuPage();
        },
        ),
      
      //Routes for Event Page
      GoRoute(
        name: RouterNames().eventPage,
        path: "/event",
        builder: (context, state) {
          return EventPage();
        },
      ),

      //Routes for Profile Page
      GoRoute(
        name: RouterNames().profilePage,
        path: "/profile",
        builder: (context, state) {
          return ProfilePage();
        },
      ),

      //Routes for Setting Page
      GoRoute(
        name: RouterNames().settingPage,
        path: "/setting",
        builder: (context, state) {
          return SettingPage();
        },
      ),

      //Routes for Event Detail Page.
      GoRoute(
        name: RouterNames().eventDetailPage,
        path: "/events",
        builder: (context, state) {
          final EventModel events = state.extra as EventModel;
          return EventDetails(events: events);
        },
      ),
    ],
  );
}
