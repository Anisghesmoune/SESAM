import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Import Flutter SVG package

class Utilis extends StatelessWidget {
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
            "Utilisateurs",
            textAlign: TextAlign.center,
          ),
          centerTitle: true,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
         
          children: <Widget>[
            SizedBox(width:screenWidth* 0.09),

            SizedBox(height: screenHeight * 0.02),
            Text(
              'le proprietaire',
              
              style: TextStyle(
                color: Color(0xFF4D7EFA),
                fontSize: screenWidth * 0.06,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            Center( // Wrapping the Column with Center widget
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  buildButton(
                    context,
                    screenWidth,
                    'administrateur',
                    'assets/images/abs',
                    () {
                      // Navigate to personal settings page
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
                      // Navigate to garage control page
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
                      // Navigate to history page
                      // Navigator.pushNamed(context, '/history');
                    },
                  ),
                  SizedBox(height: screenHeight * 0.015),
                  buildButton(
                    context,
                    screenWidth,
                    'Securite',
                    'assets/images/security-svgrepo-com.svg',
                    () {
                      // Navigate to security page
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
                      // Navigate to logout page
                      Navigator.pushNamed(context, '/logout');
                    },
                  ),
                ],
              ),
            ),
          ],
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
            SizedBox(width: screenWidth * 0.05), // Adjust the space between the icon and text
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
          ],
        ),
      ),
    );
  }
}
