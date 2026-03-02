import 'url.dart';
import 'dart:convert';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart' as http;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Import SharedPreferences

class First1 extends StatefulWidget {
  @override
  _First1State createState() => _First1State();
}

class _First1State extends State<First1> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  bool isNotValid = false;
  late SharedPreferences prefs;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
  }

  void initializeSharedPreferences() async {
    prefs = await SharedPreferences.getInstance();
  }

  void registerUser() async {
    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      try {
        var loginBody = {
          "email": emailController.text,
          "password": passwordController.text
        };

        var response = await http.post(
          Uri.parse(login),
          headers: {"Content-type": "application/json"},
          body: jsonEncode(loginBody),
        );

        if (response.statusCode == 200) {
          String? cookie = response.headers['set-cookie'];

          if (cookie != null) {
            await prefs.setString('cookie', cookie);
          }

          var jsonResponse = jsonDecode(response.body);
          var userId = jsonResponse['userId'];
          var username = jsonResponse['username'];

          Navigator.pushNamed(context, 'home');
        } else if (response.statusCode == 400) {
          setState(() {
            errorMessage = 'Invalid email or password';
          });
        } else {
          setState(() {
            errorMessage = 'Login failed: ${response.reasonPhrase}';
          });
        }
      } catch (e) {
        setState(() {
          errorMessage = 'An error occurred: $e';
        });
      }
    } else {
      setState(() {
        isNotValid = true;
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
        child: Center(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(height: screenHeight * 0.07),
                Text(
                  'Se connecter',
                  style: TextStyle(
                    color: Color(0xFF4D7EFA),
                    fontSize: screenWidth * 0.09,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: screenHeight * 0.05),
                // Email input field
                buildInputField(
                  context,
                  screenWidth,
                  screenHeight,
                  "Email",
                  "Email",
                  'assets/images/ic_twotone-alternate-email.svg',
                  emailFocusNode,
                  emailController,
                  isNotValid,false,
                ),
                SizedBox(height: screenHeight * 0.05),
                // Password input field
                buildInputField(
                  context,
                  screenWidth,
                  screenHeight,
                  "Mot de passe",
                  "Password",
                  'assets/images/ic_baseline-remove-red-eye.svg',
                  passwordFocusNode,
                  passwordController,
                  isNotValid,true,
                ),
                SizedBox(height: screenHeight * 0.06),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/first');
                    // Handle forgot password
                  },
                  child: Text(
                    'Mot de passe oublié ?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF4D7EFA),
                      fontSize: screenWidth * 0.04,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),
                // Error message
                Text(
                  errorMessage,
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: screenWidth * 0.06,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),
                // Submit button
                Container(
                  width: screenWidth * 0.74,
                  height: screenHeight * 0.06,
                  child: ElevatedButton(
                    onPressed: () {
                      registerUser();
                    },
                    style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Color(0xFF4D7EFA)),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    child: Text(
                      'Suivant',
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
                SizedBox(height: screenHeight * 0.05),
                Text(
                  'Vous n’avez pas de compte ?',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth * 0.06,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: screenHeight * 0.01),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/first1');
                    // Handle account creation
                  },
                  child: Text(
                    'Créer un compte.',
                    style: TextStyle(
                      color: Color(0xFF4D7EFA),
                      fontSize: screenWidth * 0.06,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w500,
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
    double screenHeight,
    String hintText,
    String labelText,
    String imageName,
    FocusNode focusNode,
    TextEditingController controller,
    bool isNotValid,bool obscureText,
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
