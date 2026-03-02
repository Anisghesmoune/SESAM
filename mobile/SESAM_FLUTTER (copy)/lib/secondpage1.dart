import 'url.dart';
import 'dart:convert';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kDebugMode;

class Second1 extends StatefulWidget {
  @override
  _Second1State createState() => _Second1State();
}

class _Second1State extends State<Second1> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode nomFocusNode = FocusNode();
  final FocusNode prenomFocusNode = FocusNode();
  bool isNotValid = false;
  String errorMessage = '';

void registerUser() async {
  if (prenomController.text.isNotEmpty &&
      nomController.text.isNotEmpty &&
      emailController.text.isNotEmpty &&
      passwordController.text.isNotEmpty) {
    var regbody = {
      "first_name": prenomController.text,
      "last_name": nomController.text,
      "email": emailController.text,
      "password": passwordController.text,
      "confirmPassword": passwordController.text,
    };
    try {
      var response = await http.post(
        Uri.parse(registration),
        headers: {"Content-type": "application/json"},
        body: jsonEncode(regbody),
      );

      var jsonResponse = jsonDecode(response.body);
      if (kDebugMode) {
        debugPrint(jsonResponse.toString()); // Log jsonResponse
      }
      if (response.statusCode == 200) {
        if (jsonResponse.containsKey('message')) {
          // Registration successful, navigate to the next screen
          Navigator.pushNamed(context, '/sixth');
        } else {
          // Registration failed, display error message from server
          setState(() {
            errorMessage = jsonResponse['error'] ?? 'Unknown error occurred';
          });
        }
      } else if (response.statusCode == 400) {
        // Bad request, typically due to invalid input
        setState(() {
          errorMessage = jsonResponse['error'] ?? 'Bad request: ${response.reasonPhrase}';
        });
      } else if (response.statusCode == 409) {
        // Conflict, email already exists
        setState(() {
          errorMessage = 'Email already exists';
        });
      } else {
        // Handle other status codes
        setState(() {
          errorMessage = 'Email already exists';
        });
      }
    } catch (e) {
      // Handle exceptions
      setState(() {
        errorMessage = 'There was an error: $e';
      });
    }
  } else {
    // Handle empty fields
    setState(() {
      errorMessage = 'Please fill in all fields';
    });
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
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              alignment: Alignment.center,
              child: Text(
                'Inscription',
                style: TextStyle(
                  color: Color(0xFF4D7EFA),
                  fontSize: screenWidth * 0.1,
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w700,
                ),
              ),
              margin: EdgeInsets.only(top: screenHeight * 0.1),
            ),
            SizedBox(height: screenHeight * 0.03),
            buildInputField(
              context,
              screenWidth,
              screenHeight,
              "Nom",
              "Nom",
              '',
              nomFocusNode,
              nomController,
              isNotValid,false,
            ),
            SizedBox(height: screenHeight * 0.03),
            buildInputField(
              context,
              screenWidth,
              screenHeight,
              "Prénom",
              "Prénom",
              '',
              prenomFocusNode,
              prenomController,
              isNotValid,false,
            ),
            SizedBox(height: screenHeight * 0.03),
            buildInputField(
              context,
              screenWidth,
              screenHeight,
              "Entrez votre Email",
              "Entrez votre Email",
              'assets/images/ic_twotone-alternate-email.svg',
               emailFocusNode,
               emailController,
              isNotValid,false,
            ),
            SizedBox(height: screenHeight * 0.03),
            buildInputField(
              context,
              screenWidth,
              screenHeight,
              " Mot de passe",
              " Mot de passe",
              'assets/images/ic_baseline-remove-red-eye.svg',
              passwordFocusNode,
              passwordController,
              isNotValid,true,
            ),
            SizedBox(height: screenHeight * 0.08),
            Container(
              width: screenWidth * 0.74,
              height: screenHeight * 0.06,
              margin: EdgeInsets.only(bottom: screenHeight * 0.3),
              child: ElevatedButton(
                onPressed: () {
                  registerUser();
                  
                },
                style: ButtonStyle(
                  backgroundColor:
                      MaterialStateProperty.all<Color>(Color(0xFF4D7EFA)),
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                child: Text(
                  'Suivant',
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
    );
  }
  Widget buildInputField(
  BuildContext context,
  double screenWidth,
  double screenHeight,
  String hintText,
  String labelText,
  String? imageName, // Make imageName nullable
  FocusNode focusNode,
  TextEditingController controller,
  bool isNotValid,
  bool obscureText,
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
        height: screenHeight * 0.07,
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
          children: [
            Expanded(
              child: TextField(
                onTap: () {
                  FocusScope.of(context).requestFocus(focusNode);
                },
                obscureText: obscureText,
                focusNode: focusNode,
                controller: controller,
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
            if (imageName != null && imageName.isNotEmpty) // Check if imageName is not null or empty
              SvgPicture.asset(
                imageName,
                height: screenWidth * 0.06,
                width: screenWidth * 0.06,
              ),
          ],
        ),
      ),
      if (isNotValid)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
          child: Text(
            "Entrez vos informations",
            style: TextStyle(
              color: Colors.red,
              fontSize: screenWidth * 0.04,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
    ],
  );
}


}