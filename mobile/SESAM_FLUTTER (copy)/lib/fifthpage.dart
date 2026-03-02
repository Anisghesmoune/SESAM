import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class Fifth extends StatelessWidget {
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
                'Se connecter',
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
                'Changement de mot de passe :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF4D7EFA),
                  fontSize: screenWidth * 0.06,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  height: 0,
                ),
              ),
              padding: EdgeInsets.only(bottom: screenWidth * 0.05),
            ),
            Text(
              'Entrez votre numéro de téléphone',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: screenWidth * 0.05,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                height: 0,
              ),
            ),
            Container(
              width: screenWidth * 0.8,
              height: screenHeight * 0.072,
              decoration: ShapeDecoration(
                color: Color(0xFFFBFBFB),
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1,
                    color: Color(0xFF0847EA),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                shadows: [
                  BoxShadow(
                    color: Color(0x3F000000),
                    blurRadius: 4,
                    offset: Offset(0, 4),
                    spreadRadius: 0,
                  ),
                ],
              ),
              margin: EdgeInsets.fromLTRB(
                  0, screenHeight * 0.018, 0, screenHeight * 0.08),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.only(left: screenWidth * 0.02),
                    child: Text(
                      '+213',
                      style: TextStyle(
                        color: Colors.black.withOpacity(0.5),
                        fontSize: screenWidth * 0.035,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  VerticalDivider(
                    width: screenWidth * 0.05,
                    thickness: screenWidth * 0.003,
                    color: Color(0xFF4D7EFA),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.02,
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Votre numéro de téléphone',
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.5),
                            fontSize: screenWidth * 0.035,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w400,
                          ),
                          border: InputBorder.none,
                        ),
                        keyboardType: TextInputType.phone,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: screenWidth * 0.035,
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: screenHeight * 0.02),
              width: screenWidth * 0.8,
              height: screenHeight * 0.06,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/sixth');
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
}
