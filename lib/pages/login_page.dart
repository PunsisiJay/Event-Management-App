import 'package:event_management/constants/color.dart';
import 'package:event_management/constants/constants.dart';
import 'package:event_management/services/user_service.dart';
import 'package:event_management/widgets/reusable%20widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController userFirstName = TextEditingController();
  TextEditingController userLastName = TextEditingController();
  TextEditingController userEmail = TextEditingController();
  TextEditingController userDOB = TextEditingController();
  TextEditingController userPassword = TextEditingController();
  TextEditingController userCPassword = TextEditingController();

  bool _rememberMe = true;
  bool _isPasswordShow = true;
  bool _isConfirmPasswordShow = true;

  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    userFirstName.dispose();
    userLastName.dispose();
    userEmail.dispose();
    userDOB.dispose();
    userPassword.dispose();
    userCPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMidBlueColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  "Enter Your Personal Details",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                    color: kMainAppColor,
                  ),
                ),

                SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: userFirstName,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Please enter the First Name";
                            }
                            return null;
                          },
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: kMainAppColor,
                          ),
                          decoration: InputDecoration(
                            hintText: "First Name",
                            hintStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: kWhitecolor,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kWhitecolor,
                                width: 2,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kMainAppColor,
                                width: 2,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 25,
                              horizontal: 20,
                            ),
                          ),
                        ),

                        SizedBox(height: 15),

                        //Last Name
                        TextFormField(
                          controller: userLastName,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Please enter your last name";
                            }
                            return null;
                          },
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: kMainAppColor,
                          ),
                          decoration: InputDecoration(
                            hintText: "Last Name",
                            hintStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: kWhitecolor,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kWhitecolor,
                                width: 2,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kMainAppColor,
                                width: 2,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 25,
                              horizontal: 20,
                            ),
                          ),
                        ),

                        SizedBox(height: 15),

                        //Email
                        TextFormField(
                          controller: userEmail,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Please enter your Email.";
                            }
                            return null;
                          },
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: kMainAppColor,
                          ),
                          decoration: InputDecoration(
                            hintText: "Email",
                            hintStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: kWhitecolor,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kWhitecolor,
                                width: 2,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kMainAppColor,
                                width: 2,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 25,
                              horizontal: 20,
                            ),
                          ),
                        ),

                        SizedBox(height: 15),
                        
                        //Date picker for select date.
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                DateTime? value = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime(2030),
                                );
                                if (value != null) {
                                  setState(() {
                                    _selectedDate = value;
                                    userDOB.text = DateFormat.yMMMd().format(
                                      value,
                                    );
                                  });
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: kMainAppColor,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_month, color: kMidBlueColor,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      "Date of Birth",
                                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: kMidBlueColor),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                controller: userDOB,
                                readOnly: true,
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: kMainAppColor),
                                decoration: InputDecoration(
                                  hintText: "Birth Date",
                                  hintStyle: TextStyle(fontSize: 18, color: kWhitecolor),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        SizedBox(height: 15),

                        //Password
                        TextFormField(
                          obscureText: _isPasswordShow,
                          controller: userPassword,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Please enter your password";
                            } else if (value.length < 8) {
                              return "Your entered password has less than 8 characters.";
                            }
                            return null;
                          },
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: kMainAppColor,
                          ),
                          decoration: InputDecoration(
                            hintText: "Password",
                            hintStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: kWhitecolor,
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _isPasswordShow = !_isPasswordShow;
                                });
                              },
                              icon: Icon(
                                _isPasswordShow
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: kMainAppColor,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kWhitecolor,
                                width: 2,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kMainAppColor,
                                width: 2,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 25,
                              horizontal: 20,
                            ),
                          ),
                        ),

                        SizedBox(height: 15),

                        //Confirm Password
                        TextFormField(
                          obscureText: _isConfirmPasswordShow,
                          controller: userCPassword,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "";
                            }
                            return null;
                          },
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: kMainAppColor,
                          ),
                          decoration: InputDecoration(
                            hintText: "Confirm password",
                            hintStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: kWhitecolor,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kWhitecolor,
                                width: 2,
                              ),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _isConfirmPasswordShow =
                                      !_isConfirmPasswordShow;
                                });
                              },
                              icon: Icon(
                                _isConfirmPasswordShow
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: kMainAppColor,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: kMainAppColor,
                                width: 2,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 25,
                              horizontal: 20,
                            ),
                          ),
                        ),

                        SizedBox(height: 10),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Text(
                                "Remember me for the next time.",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: kWhitecolor,
                                ),
                              ),
                              Expanded(
                                child: CheckboxListTile(
                                  activeColor: kMainAppColor,
                                  value: _rememberMe,
                                  onChanged: (value) {
                                    setState(() {
                                      _rememberMe = value!;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 15),

                        //Submit Button
                        GestureDetector(
                          onTap: () async {
                            if (_formKey.currentState!.validate()) {
                              String user_FirstName = userFirstName.text;
                              String user_LastName = userLastName.text;
                              String user_Email = userEmail.text;
                              String user_BOD = userDOB.text;
                              String user_Password = userPassword.text;
                              String user_CPassword = userCPassword.text;

                              await UserService.storeUserData(
                                u_Fname: user_FirstName,
                                u_Lname: user_LastName,
                                u_Email: user_Email,
                                u_BOD: user_BOD,
                                u_Password: user_Password,
                                u_CPassword: user_CPassword,
                                context: context,
                              );

                              if (mounted) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginPage(),
                                  ),
                                );
                              }
                            }
                          },
                          child: CustomButton(
                            buttonName: "Sumbit",
                            buttonColor: kMainAppColor, 
                            nameColor: kMidBlueColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
