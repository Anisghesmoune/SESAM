import 'package:flutter/material.dart';
import 'package:flutter_application_3/url.dart';
import 'dart:convert'; // Add this import for json encoding/decoding
import 'package:http/http.dart' as http; // Add this import for making HTTP requests

class Sixth extends StatelessWidget {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  final TextEditingController thirdController = TextEditingController();
  final TextEditingController fourthController = TextEditingController();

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
                'Vérification',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF4D7EFA),
                  fontSize: screenHeight * 0.05,
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w700,
                ),
              ),
              margin: EdgeInsets.fromLTRB(
                  0, screenHeight * 0.078, 0, screenHeight * 0.08),
            ),
            Container(
              child: Text(
                'Entrez votre code reçu :',
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: screenWidth * 0.055,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 0,
                ),
              ),
              padding: EdgeInsets.only(bottom: screenWidth * 0.15),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: screenHeight * 0.09),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.06,
                      ),
                      child: TextField(
                        controller: firstController,
                        maxLength: 1,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(counterText: ''),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.06,
                      ),
                      child: TextField(
                        controller: secondController,
                        maxLength: 1,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(counterText: ''),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.06,
                      ),
                      child: TextField(
                        controller: thirdController,
                        maxLength: 1,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(counterText: ''),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.06,
                      ),
                      child: TextField(
                        controller: fourthController,
                        maxLength: 1,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(counterText: ''),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'SMS non reçu ? ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth * 0.05,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, 'sent');
                  },
                  child: Text(
                    'Renvoyer ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF4D7EFA),
                      fontSize: screenWidth * 0.055,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w500,
                      height: 0,
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: screenHeight * 0.03),
              width: screenWidth * 0.8,
              height: screenHeight * 0.06,
              child: ElevatedButton(
                onPressed: () {
                  // Register user when the button is pressed
                  registerUser(context);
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
                  'Vérifier',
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

  void registerUser(BuildContext context) async {
    // Get the input values
    String code = firstController.text +
        secondController.text +
        thirdController.text +
        fourthController.text;
    print('Entered code: $code');

    // Perform the HTTP POST request for user registration
    var regBody = {
      "code": code,
      // Add other necessary parameters here
    };

    try {
      var response = await http.post(
        Uri.parse(validation),
        headers: {"Content-type": "application/json"},
        body: jsonEncode(regBody),
      );

      // Check the response status code
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        if (jsonResponse['status']) {
          // Registration successful, navigate to the home screen
          Navigator.pushNamed(context, 'home');
        } else {
          // Registration failed, display an error message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(jsonResponse['message'] ?? 'Échec de l\'enregistrement'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        // Registration failed, display an error message based on the status code
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Échec de l\'enregistrement: ${response.reasonPhrase}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Error occurred during registration, display an error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de l\'enregistrement: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
