import 'url.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/flutter_svg.dart'; // Import Flutter SVG package

class PersonalParameters5 extends StatelessWidget {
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
            "Controlle de garage",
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  buildButton(
                    context,
                    screenWidth,
                    'Ouvrir',
                    'assets/images/up-arrow-1-svgrepo-com(1).svg',
                    () {
                      // Fonction pour l'action d'ouverture
                      openAction();
                    },
                  ),
                  SizedBox(height: screenHeight * 0.17),
                  buildButton(
                    context,
                    screenWidth,
                    'Fermer',
                    'assets/images/down-arrow-1-svgrepo-com(2).svg',
                    () {
                      // Fonction pour l'action de fermeture
                      closeAction();
                    },
                  ),
                  SizedBox(height: screenHeight * 0.17),
                  buildButton(
                    context,
                    screenWidth,
                    'Arreter',
                    'assets/images/Vector.svg',
                    () {
                      // Fonction pour l'action d'arrêt
                      stopAction();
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

  Widget buildButton(
    BuildContext context,
    double screenWidth,
    String text,
    String iconPath,
    VoidCallback onPressed,
  ) {
    return Container(
      width: screenWidth * 0.8,
      height: MediaQuery.of(context).size.height * 0.08,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(
            Color(0xFF4D7EFA),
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
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: screenWidth * 0.08,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: screenWidth * 0.25),
            SvgPicture.asset(
              iconPath,
              width: screenWidth * 0.06,
              height: MediaQuery.of(context).size.height * 0.054,
            ),
            SizedBox(width: screenWidth * 0.05), // Adjust the space between the icon and text
          ],
        ),
      ),
    );
  }

  void openAction() async {
    try {
      var response = await http.get(
        Uri.parse(onnn),
      );

      // Handle response based on status code
      if (response.statusCode == 200) {
        // Handle successful response
      } else {
        // Handle error response
      }
    } catch (e) {
      // Handle exceptions
    }
  }

  void closeAction() async {
    try {
      var response = await http.get(
        Uri.parse(offf),
      );

      // Handle response based on status code
      if (response.statusCode == 200) {
        // Handle successful response
      } else {
        // Handle error response
      }
    } catch (e) {
      // Handle exceptions
    }
  }

  void stopAction() async {
    try {
      var response = await http.get(
        Uri.parse('url_pour_arreter'),
      );

      // Handle response based on status code
      if (response.statusCode == 200) {
        // Handle successful response
      } else {
        // Handle error response
      }
    } catch (e) {
      // Handle exceptions
    }
  }
}
