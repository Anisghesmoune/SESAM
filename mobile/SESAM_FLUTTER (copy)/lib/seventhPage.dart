import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';

class Seven extends StatelessWidget {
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
                'changement de mot de passe',
                style: TextStyle(
                  color: Color(0xFF4D7EFA),
                  fontSize: screenWidth * 0.07,
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w500,
                ),
              ),
              margin: EdgeInsets.only(top: screenHeight * 0.1),
            ),
            SizedBox(height: screenHeight * 0.03),
            buildInputField(screenWidth, "Email", "Email", 'assets/images/ic_twotone-alternate-email.svg'),
            SizedBox(height: screenHeight * 0.03),
            buildInputField(screenWidth, "Mot de passe", "Mot de passe", 'assets/images/ic_baseline-remove-red-eye.svg'),
            SizedBox(height: screenHeight * 0.03),
            buildInputField(screenWidth, "Confirmer votre mot de passe", "Confirm Mot de passe", 'assets/images/ic_baseline-remove-red-eye.svg'),
            SizedBox(height: screenHeight * 0.08),
            Container(
              width: screenWidth * 0.74,
              height: screenHeight * 0.06,
              margin: EdgeInsets.only(bottom: screenHeight * 0.3),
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
                  'confirmer',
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
          child: Text(
            labelText,
            style: TextStyle(
              color: Colors.black,
              fontSize: screenWidth * 0.04,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w500,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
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
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyle(
                      color: Colors.black.withOpacity(0.5),
                      fontSize: screenWidth * 0.04,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w400,
                    ),
                    border: InputBorder.none,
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
      ],
    );
  }
}
