import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';

class Four extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: PreferredSize(
        preferredSize:
            Size.fromHeight(73.0), // Adjust the preferred height as needed
        child: AppBar(
          backgroundColor: Color(0xFF4D7EFA),
          title: Text('My App'), // Add title text if needed
          // Add leading and actions if needed
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
            alignment: Alignment.center,
            child: const Text(
              'Inscription',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF4D7EFA),
                fontSize: 36,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w700,
              ),
            ),
            margin: EdgeInsets.fromLTRB(0, 78, 0, 80),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0, // Modified position to 0
                top: -35,
                child: Text(
                  ' Entrez votre numero telephone',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                ),
              ),
              Container(
                width: 297,
                height: 55,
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
                margin: EdgeInsets.fromLTRB(0, 15, 0, 80),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                 // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '+213',
                            style: TextStyle(
                              color: Colors.black.withOpacity(0.5),
                              fontSize: 16,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                    VerticalDivider( // Removed 'const' keyword
                      width: 40,
                      thickness: 0.50,
                      endIndent: 0,
                      indent: 0,
                   color: Color(0xFF4D7EFA),
                    ), // Removed trailing comma
                  ],
                ),
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(top: 0),
            width: 296,
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 112, vertical: 15),
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
              color: Color(0xFF4D7EFA),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Suivant',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(0, 40, 0, 0),
            child: const Text(
              'Forget Password',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF4D7EFA),
                fontSize: 15,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w500,
                height: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
