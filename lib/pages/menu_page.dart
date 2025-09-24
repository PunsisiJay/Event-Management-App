import 'package:event_management/constants/color.dart';
import 'package:event_management/constants/constants.dart';
import 'package:event_management/pages/event_page.dart';
import 'package:event_management/pages/welcome_page.dart';
import 'package:event_management/routes/router_names.dart';
import 'package:event_management/widgets/elevated_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMidBlueColor,
      appBar: AppBar(
        backgroundColor: kMidBlueColor,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => WelcomePage()),
            );
          },
          icon: Icon(Icons.arrow_back, size: 30, color: kMainAppColor),
        ),
        title: Text(
          "Menu",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w600,
            color: kMainAppColor,
          ),
        ),
      ),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Event Button.
            SizedBox(
              width: 180,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  GoRouter.of(context).pushNamed(RouterNames().eventPage);
                  //GoRouter.of(context).go("/event");
                }, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: kMainAppColor,
                  foregroundColor: kMainBlackColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Icon(Icons.event, size: 30, color: kMidBlueColor,),
                      SizedBox(
                        width: 15,
                      ),
                      Text("Event", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: kMidBlueColor),),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 20,
            ),

            //Profile Button
            SizedBox(
              width: 180,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  GoRouter.of(context).pushNamed(RouterNames().profilePage);
                  //GoRouter.of(context).go("/event");
                }, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: kMainAppColor,
                  foregroundColor: kMainBlackColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Icon(Icons.person_outline, size: 30, color: kMidBlueColor,),
                      SizedBox(
                        width: 15,
                      ),
                      Text("Profile", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: kMidBlueColor),),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 20,
            ),

            //Setting Button
            SizedBox(
              width: 180,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  GoRouter.of(context).pushNamed(RouterNames().settingPage);
                  //GoRouter.of(context).go("/event");
                }, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: kMainAppColor,
                  foregroundColor: kMainBlackColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Icon(Icons.settings, size: 30, color: kMidBlueColor,),
                      SizedBox(
                        width: 15,
                      ),
                      Text("Setting", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: kMidBlueColor),),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 20,
            ),

            SizedBox(
              width: 180,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  GoRouter.of(context).pushNamed(RouterNames().welcomePage);
                  //GoRouter.of(context).go("/event");
                }, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: kMainAppColor,
                  foregroundColor: kMainBlackColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Icon(Icons.logout_outlined, size: 30, color: kMidBlueColor,),
                      SizedBox(
                        width: 10,
                      ),
                      Text("SignOut", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: kMidBlueColor),),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
