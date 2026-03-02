import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MyTableWidget extends StatefulWidget {
  @override
  _MyTableWidgetState createState() => _MyTableWidgetState();
}

class _MyTableWidgetState extends State<MyTableWidget> {
  List<List<String>> tableData = []; // Store history data

  @override
  void initState() {
    super.initState();
    fetchHistoryData(); // Fetch history data when widget initializes
  }

  Future<void> fetchHistoryData() async {
    try {
      var response = await http.get(Uri.parse('http://172.20.10.5:3000/garage/android/history'));
      if (response.statusCode == 200) {
        // Parse history data from JSON response
        Map<String, dynamic> jsonData = jsonDecode(response.body);
        List<dynamic> history = jsonData['history'];
        List<List<String>> data = [];
        int count = 0; // Counter to limit the display to about 15 entries
        for (var record in history) {
          if (count >= 15) break; // Stop adding entries if the count reaches 15
          data.add([record['timestamp'], record['event'], record['user']]);
          count++;
        }
        setState(() {
          tableData = data; // Update history data in state
        });
      } else {
        // Handle error if unable to fetch history data
        print('Failed to fetch history data: ${response.reasonPhrase}');
      }
    } catch (error) {
      print('Error fetching history data: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('Historique'),
        backgroundColor: Color(0xFF4D7EFA),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: SizedBox(
            width: screenWidth,
            child: DataTable(
              columnSpacing: screenWidth * 0.055, // Adjust column spacing for responsiveness
              columns: <DataColumn>[
                DataColumn(
                  label: Text('Date et heure'),
                  // Flexibly adjust column width based on screen width
                  numeric: false,
                ),
                DataColumn(
                  label: Text('Événement'),
                  // Flexibly adjust column width based on screen width
                  numeric: false,
                ),
                DataColumn(
                  label: Text('Utilisateur'),
                  // Flexibly adjust column width based on screen width
                  numeric: false,
                ),
              ],
              rows: List.generate(tableData.length, (index) {
                return DataRow(
                  cells: [
                    DataCell(Text(tableData[index][0])),
                    DataCell(Text(tableData[index][1])),
                    DataCell(Text(tableData[index][2])),
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
