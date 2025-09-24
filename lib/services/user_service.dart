import 'package:flutter/material.dart';

class UserService {
  static Future<void> storeUserData({
    required String u_Fname,
    required String u_Lname,
    required String u_Email,
    required String u_BOD,
    required String u_Password,
    required String u_CPassword,
    required BuildContext context,
  }) async {
    try {
      if (u_Password != u_CPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Your confirm password does not match with the password.",
            ),
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Your data was successfully added")),
      );
    } catch (err) {
      print(err.toString());
    }
  }
}
