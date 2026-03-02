import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/flutter_svg.dart';

class PersonalParameters3 extends StatelessWidget {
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
            "Domicile",
            textAlign: TextAlign.center,
          ),
          centerTitle: true,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: screenHeight * 0.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/abstract-user-flat-1.svg',
                    width: screenWidth * 0.3,
                    height: screenHeight * 0.25,
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Text(
                    'name user',
                    style: TextStyle(
                      fontSize: screenWidth * 0.06,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.06),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  buildButton(
                    context,
                    screenWidth,
                    'parametre personnelles',
                    'assets/images/user-settings-svgrepo-com(1).svg',
                    () {
                      Navigator.pushNamed(context, 'personal_settings');
                    },
                  ),
                  SizedBox(height: screenHeight * 0.015),
                  buildButton(
                    context,
                    screenWidth,
                    'controlle de garage',
                    'assets/images/private-garage-svgrepo-com(2).svg',
                    () {
                      Navigator.pushNamed(context, 'garage_control');
                    },
                  ),
                  SizedBox(height: screenHeight * 0.015),
                  buildButton(
                    context,
                    screenWidth,
                    'Historique',
                    'assets/images/private-garage-svgrepo-com(2).svg',
                    () {
                      Navigator.pushNamed(context, '/history');
                    },
                  ),
                  SizedBox(height: screenHeight * 0.015),
                  buildButton(
                    context,
                    screenWidth,
                    'Securite',
                    'assets/images/security-svgrepo-com.svg',
                    () {
                      Navigator.pushNamed(context, 'security');
                    },
                  ),
                  SizedBox(height: screenHeight * 0.015),
                  buildButton(
                    context,
                    screenWidth,
                    'Deconnexion',
                    'assets/images/arrow-right-svgrepo-com.svg',
                    () {
                      _logout(context);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildButton(BuildContext context, double screenWidth, String text, String iconPath, VoidCallback onPressed) {
    return Container(
      width: screenWidth * 0.84,
      height: MediaQuery.of(context).size.height * 0.06,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(
            Color(0xFFFBFBFB),
          ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              side: BorderSide(width: 1, color: Color(0xFF0847EA)),
              borderRadius: BorderRadius.circular(screenWidth * 0.03),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(
              iconPath,
              width: screenWidth * 0.04,
              height: MediaQuery.of(context).size.height * 0.04,
            ),
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black.withOpacity(0.68),
                fontSize: screenWidth * 0.05,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: screenWidth * 0.05),
          ],
        ),
      ),
    );
  }

  void _logout(BuildContext context) async {
    try {
      // Send logout request to server
      final response = await http.get(Uri.parse('http://172.20.10.3:3000/auth/android/logout'));

      if (response.statusCode == 200) {
        // Logout successful
        print('Logout successful');
        // Navigate to login page or any other desired page after logout
        Navigator.pushReplacementNamed(context, '/logout');
      } else {
        // Logout failed
        print('Logout failed');
      }
    } catch (error) {
      // Error occurred during logout
      print('Error during logout: $error');
    }
  }
}
