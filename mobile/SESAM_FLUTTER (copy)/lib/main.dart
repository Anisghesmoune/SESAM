import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:cookie_jar/cookie_jar.dart';
import 'package:flutter_application_3/fall.dart';
import 'package:flutter_application_3/hist.dart';
import 'package:flutter_application_3/para.dart';
import 'package:flutter_application_3/para1.dart';
import 'package:flutter_application_3/para4.dart';
import 'package:flutter_application_3/para5.dart';
import 'package:flutter_application_3/pata2.dart';
import 'package:flutter_application_3/utilis.dart';
import 'package:flutter_application_3/codeSent.dart';
import 'package:flutter_application_3/eightPage.dart';
import 'package:flutter_application_3/fifthpage.dart';
import 'package:flutter_application_3/firstpage.dart';
import 'package:flutter_application_3/sixthpage.dart';
import 'package:flutter_application_3/Secondpage.dart';
import 'package:flutter_application_3/firstpage1.dart';
import 'package:flutter_application_3/loginpage.dart'; 
import 'package:flutter_application_3/secondpage1.dart';
import 'package:flutter_application_3/seventhPage.dart';
import 'package:flutter_application_3/fourthpage1.dart';
void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Login1(),
      routes: {
        '/login': (context) => First1(),
        '/first1': (context) => Second1(),
        '/second1': (context) => Four1(),
        '/Four1': (context) => Sixth(),
        '/first': (context) => Fifth(),
        '/fifth': (context) => Sixth(),
        '/Fifth1': (context) => Eight(),
        '/sixth': (context) => Eight(),
        'eighth': (context) => Seven(),
        'fall': (context) => Intofall(),
        'sent': (context) => sent(),
        'sent1': (context) => sent(),
        'home': (context) => PersonalParameters3(),
        'personal_settings': (context) => PersonalParameters(),
        'security': (context) => PersonalParameters2(),
        'garage_control': (context) => PersonalParameters5(),
        'personal_settings11': (context) => PersonalParameters1(),
        '/history': (context) => MyTableWidget(),
        '/logout': (context) => Login1(),
      },
    );
  }
}
