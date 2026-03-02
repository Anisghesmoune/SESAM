import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class sent extends StatelessWidget {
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
                'vérification',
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
                'Entrez votre code recu :',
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
              padding: EdgeInsets.only(bottom: screenHeight * 0.07),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: screenWidth *
                              0.06), // Adjust the padding as needed
                      child: Divider(
                        color: Colors.black,
                        thickness: 1,
                        height: 1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: screenWidth *
                              0.06), // Adjust the padding as needed
                      child: Divider(
                        color: Colors.black,
                        thickness: 1,
                        height: 1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: screenWidth *
                              0.06), // Adjust the padding as needed
                      child: Divider(
                        color: Colors.black,
                        thickness: 1,
                        height: 1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.06,
                      ), // Adjust the padding as needed
                      child: Divider(
                        color: Colors.black,
                        thickness: 1,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              child: Text(
                'le nouveau code sera envoyer en 30s :',
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: screenWidth * 0.04,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 0,
                ),
              ),
              padding: EdgeInsets.only(bottom: screenWidth * 0.1),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
           
              children: [
               // Container(
                
                //child:
                Text(
                  'Email non recu ? ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth * 0.05,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                ),
                //),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, 'sent');
                    // Navigator.pop(context);
                 // Navigator.popUntil(context, ModalRoute.withName('sent'));
                  // Navigator.pushNamed(context, 'sent');
                    // Handle account creation
                  },
                child:Text(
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
                  Navigator.pushNamed(context, '/first1');
                 
                  // Handle button press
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
                  'Verifier',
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
