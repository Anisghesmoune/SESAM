import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; 

class PersonalParameters1 extends StatelessWidget {
  // Create focus nodes and controller for email fields
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final TextEditingController emailController2 = TextEditingController(); // Define for second email field
  final FocusNode emailFocusNode2 = FocusNode(); // Define for second email field
  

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
            "Paramètres personnels",
            textAlign: TextAlign.center,
          ),
          centerTitle: true,
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(height: screenHeight * 0.045), // Corrected typo
                Column(
                  children: [
                    SvgPicture.asset(
                      'assets/images/abstract-user-flat-1.svg',
                      width: screenWidth * 0.2,
                      height: screenHeight * 0.15,
                    ),
                    Text(
                      'name user',
                      style: TextStyle(
                        fontSize: screenWidth * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.04),
                buildInputField(
                  context,
                  screenWidth,
                  "Nom",
                  "Entrez votre nom",
                  "",
                  emailFocusNode,
                  emailController,
                ),
                SizedBox(height: screenHeight * 0.04),
                buildInputField(
                  context,
                  screenWidth,
                  "Prenom",
                  "Entrez votre prénom",
                  "",
                  emailFocusNode2,
                  emailController2,
                ),
                
              
                SizedBox(height: screenHeight * 0.065),
                Container(
                  width: screenWidth * 0.74,
                  height: screenHeight * 0.06,
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle login
                    },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all<Color>(
                        Color(0xFF4D7EFA),
                      ),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    child: Text(
                      'Confirmer',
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
    String labelText,
    String hintText,
    String imageName,
    FocusNode focusNode,
    TextEditingController controller,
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
                child: TextField(
                  onTap: () {
                    FocusScope.of(context).requestFocus(focusNode);
                  },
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
              imageName.isNotEmpty
                  ? SvgPicture.asset(
                      imageName,
                      height: screenWidth * 0.06,
                      width: screenWidth * 0.06,
                    )
                  : SizedBox(),
            ],
          ),
        ),
      ],
    );
  }
}
