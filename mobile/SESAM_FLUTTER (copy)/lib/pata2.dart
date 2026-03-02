import 'dart:convert';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class PersonalParameters2 extends StatelessWidget {
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final FocusNode oldPasswordFocusNode = FocusNode();
  final FocusNode newPasswordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();

  Future<void> updatePassword(BuildContext context) async {
    final String oldPassword = oldPasswordController.text;
    final String newPassword = newPasswordController.text;
    final String confirmPassword = confirmPasswordController.text;

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String cookie = prefs.getString('cookie') ?? '';

    // Perform password validation
    if (newPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Passwords do not match'),
      ));
      return;
    }

    final Map<String, String> data = {
      'password': oldPassword,
      'newPassword': newPassword,
      'confirmPassword': confirmPassword,
    };

    final Uri url =
        Uri.parse('http://172.20.10.5:3000/auth/android/updatepassword');

    try {
      final http.Response response = await http.post(
        url,
        body: json.encode(data),
        headers: {
          'Content-Type': 'application/json',
          'Cookie': cookie,
        },
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Password updated successfully'),
        ));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Failed to update password'),
        ));
      }
    } catch (error) {
      print(error.toString());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('An error occurred'),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.07),
        child: AppBar(
          backgroundColor: Color(0xFF4D7EFA),
          title: Text(
            "Securite",
            textAlign: TextAlign.center,
          ),
          centerTitle: true,
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(height: screenHeight * 0.025),
                Column(
                  children: [
                    // Your existing UI code here
                  ],
                ),
                SizedBox(height: screenHeight * 0.04),
                buildInputField(
                  context,
                  screenWidth,
                  "Ancien mot de passe",
                  "Entrez votre ancien mot de passe",
                  'assets/images/ic_baseline-remove-red-eye.svg',
                  oldPasswordFocusNode,
                  oldPasswordController,
                ),
                SizedBox(height: screenHeight * 0.04),
                buildInputField(
                  context,
                  screenWidth,
                  "Nouveau mot de passe",
                  "Entrez votre nouveau mot de passe",
                  'assets/images/ic_baseline-remove-red-eye.svg',
                  newPasswordFocusNode,
                  newPasswordController,
                ),
                SizedBox(height: screenHeight * 0.04),
                buildInputField(
                  context,
                  screenWidth,
                  "Confirmation",
                  "Confirmez votre mot de passe",
                  'assets/images/ic_baseline-remove-red-eye.svg',
                  confirmPasswordFocusNode,
                  confirmPasswordController,
                ),
                SizedBox(height: screenHeight * 0.06),
                Container(
                  width: screenWidth * 0.74,
                  height: screenHeight * 0.06,
                  child: ElevatedButton(
                    onPressed: () {
                      updatePassword(context);
                    },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all<Color>(
                        Color(0xFF4D7EFA),
                      ),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    child: Text(
                      'Confirmer',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: screenWidth * 0.05,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w500,
                      ),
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

  Widget buildInputField(
    BuildContext context,
    double screenWidth,
    String labelText,
    String hintText,
    String imageName,
    FocusNode focusNode,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
          child: Text(
            labelText,
            style: TextStyle(
              color: Colors.black.withOpacity(0.9),
              fontSize: screenWidth * 0.04,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: 3),
        Container(
          width: screenWidth * 0.8,
          height: screenWidth * 0.15,
          decoration: BoxDecoration(
            color: Color(0xFFFBFBFB),
            border: Border.all(width: 1, color: Color(0xFF0847EA)),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Color(0x3F000000),
                blurRadius: 4,
                offset: Offset(0, 4),
                spreadRadius: 0,
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TextField(
                  onTap: () {
                    FocusScope.of(context).requestFocus(focusNode);
                  },
                  focusNode: focusNode,
                  controller: controller,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyle(
                      color: Colors.black.withOpacity(0.5),
                      fontSize: screenWidth * 0.04,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w400,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(10),
                  ),
                  style: TextStyle(
                    color: Colors.black.withOpacity(0.9),
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              imageName.isNotEmpty
                  ? SvgPicture.asset(
                      imageName,
                      height: screenWidth * 0.06,
                      width: screenWidth * 0.06,
                    )
                  : SizedBox(),
            ],
          ),
        ),
      ],
    );
  }
}
