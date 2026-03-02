import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';

class Verif1 extends StatelessWidget {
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
          title: Text('My App'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              alignment: Alignment.center,
              child: Text(
                'Verification',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF4D7EFA),
                  fontSize: screenWidth * 0.1,
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w700,
                ),
              ),
              margin: EdgeInsets.fromLTRB(0, screenHeight * 0.076, 0, screenHeight * 0.03),
            ),
            SizedBox(height: screenHeight * 0.05),
            Text(
              'Changement de mot de passe :',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF0847EA),
                fontSize: screenWidth * 0.05,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: screenHeight * 0.05),
            buildInputField(screenWidth, "Entrer le nouveau mot de passe", "Nouveau mot de passe",'assets/images/ic_baseline-remove-red-eye.svg'),
           SizedBox(height: screenHeight * 0.05),
            buildInputField(screenWidth, "Confirmer votre mot de passe", "Confirmer le nouveau mot de passe",'assets/images/ic_baseline-remove-red-eye.svg'),
            SizedBox(height: screenHeight * 0.1),
            Container(
              width: screenWidth * 0.8,
              height: screenHeight * 0.06,
              margin: EdgeInsets.only(bottom: screenHeight * 0.1),
              child: ElevatedButton(
                onPressed: () {
                  // Handle button press
                },
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all<Color>(Color(0xFF4D7EFA)),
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

  Widget buildInputField(double screenWidth, String hintText, String labelText, String imageName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
          child: Text(
            labelText,
            style: TextStyle(
              color: Colors.black,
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
          //margin: EdgeInsets.only(top: screenWidth * 0.02), // Adjusted margin
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                hintText,
                style: TextStyle(
                  color: Colors.black.withOpacity(0.5),
                  fontSize: screenWidth * 0.04,
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w400,
                ),
              ),
             SvgPicture.asset( // Use SvgPicture.asset to load SVG images
                imageName,
                height: screenWidth * 0.06,
                width: screenWidth * 0.06,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
