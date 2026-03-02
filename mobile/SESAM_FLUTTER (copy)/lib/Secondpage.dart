import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';

class Second extends StatelessWidget {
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
        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            margin: EdgeInsets.fromLTRB(0, 100, 0, 0),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 55, // Adjusted top position to move text above the box
                left: 5, // Adjusted left position to align text with the box
                child: const Text(
                  'Email',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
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
                margin: EdgeInsets.fromLTRB(0, 85, 0, 0),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text(
                              'Email',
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
                      Container(
                        child: const Image(
                          image: AssetImage(
                              'assets/images/Prjt9__1_-removebg-preview 1.png'),
                          height: 40,
                          width: 40,
                        ),
                        padding: const EdgeInsets.fromLTRB(0, 0, 5, 0),
                        // alignment: Alignment.centerRight,
                      ),
                    ]),
              )
            ],
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 30, // Adjusted top position to move text above the box
                left: 4, // Adjusted left position to align text with the box
                child: const Text(
                  'Mot de passe',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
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
                  margin: EdgeInsets.fromLTRB(0, 62, 0, 0),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                'Mot de passe',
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
                        Container(
                          child: const Image(
                            image: AssetImage(
                                'assets/images/Prjt9__1_-removebg-preview 1.png'),
                            height: 40,
                            width: 40,
                          ),
                          padding: const EdgeInsets.fromLTRB(0, 0, 5, 0),
                          // alignment: Alignment.centerRight,
                        ),
                      ]))
            ],
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 32, // Adjusted top position to move text above the box
                left: 4, // Adjusted left position to align text with the box
                child: const Text(
                  'Confirmer votre mot de passe',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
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
                  margin: EdgeInsets.fromLTRB(0, 62, 0, 80),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                                padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                child: const Text(
                                  'Confirmer votre mot de passe',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                    height: 0,
                                  ),
                                )),
                          ),
                        ),
                        Container(
                          child: const Image(
                            image: AssetImage(
                                'assets/images/Prjt9__1_-removebg-preview 1.png'),
                            height: 40,
                            width: 40,
                          ),
                          padding: const EdgeInsets.fromLTRB(0, 0, 5, 00),

                          margin: EdgeInsets.only(
                              bottom: 0), // alignment: Alignment.centerRight,
                        ),
                      ]))
            ],
          ),
          Container(
            margin: EdgeInsets.only(bottom: 100),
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
              //  mainAxisSize: MainAxisSize.min,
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
        ],
      ),
    );
  }
}
