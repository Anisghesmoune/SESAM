import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';


class User {
  final String firstName;
  final String lastName;
  final String email;

  User({required this.firstName, required this.lastName, required this.email});
}

class PersonalParameters extends StatefulWidget {
  @override
  _PersonalParametersState createState() => _PersonalParametersState();
}

class _PersonalParametersState extends State<PersonalParameters> {
  late Future<User> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = fetchUserData();
  }

  Future<User> fetchUserData() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? cookie = prefs.getString('cookie');

      if (cookie == null) {
        throw Exception('Cookie not found in SharedPreferences');
      }

      final Uri url = Uri.parse('http://172.20.10.5:3000/auth/android/getData');

      final http.Response response = await http.get(
        url,
        headers: {'Cookie': cookie},
      );

      if (response.statusCode == 200) {
        final String info = response.body;

        // Extract individual parts
        List<String> parts = info.split(RegExp(r'[;]'));
        String email = parts[0];
        String lastName = parts[1];
        String firstName = parts[2];

        return User(firstName: firstName, lastName: lastName, email: email);
      } else {
        throw Exception('Failed to load user data. Status code: ${response.statusCode}');
      }
    } catch (error) {
      throw Exception('Failed to load user data: $error');
    }
  }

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
      body: FutureBuilder<User>(
        future: _userFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          } else {
            final User user = snapshot.data!;
            return SingleChildScrollView(
              child: Center(
                child: Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      SizedBox(height: screenHeight * 0.025),
                      Column(
                        children: [
                          SvgPicture.asset(
                            'assets/images/abstract-user-flat-1.svg',
                            width: screenWidth * 0.2,
                            height: screenHeight * 0.15,
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Modifier vos informations',
                            style: TextStyle(
                              fontSize: screenWidth * 0.06,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.04),
                      buildTextFormField(
                        context,
                        screenWidth,
                        "Prénom",
                        "assets/images/user.svg",
                        user.firstName,
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      buildTextFormField(
                        context,
                        screenWidth,
                        "Nom de famille",
                        "assets/images/user.svg",
                        user.lastName,
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      buildTextFormField(
                        context,
                        screenWidth,
                        "Email",
                        "assets/images/email.svg",
                        user.email,
                      ),
                      SizedBox(height: screenHeight * 0.05),
                      Container(
                        width: screenWidth * 0.74,
                        height: screenHeight * 0.06,
                        child: ElevatedButton(
                          onPressed: () {
                            // Handle form submission
                            // You can update the user information here
                          },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                              Color(0xFF4D7EFA),
                            ),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                          child: Text(
                            'Enregistrer',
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
            );
          }
        },
      ),
    );
  }

  Widget buildTextFormField(
    BuildContext context,
    double screenWidth,
    String labelText,
    String imageName,
    String initialValue,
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
                child: TextFormField(
                  initialValue: initialValue,
                  decoration: InputDecoration(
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
