import 'package:demo/staff/staff%20home.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:myapp/staff/staff%20home.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewReply());
}

class ViewReply extends StatelessWidget {
  const ViewReply({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Bookings',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ViewServices(title: 'View Bookings'),
    );
  }
}

class ViewServices extends StatefulWidget {
  const ViewServices({super.key, required this.title});

  final String title;

  @override
  State<ViewServices> createState() => _ViewServicesState();
}

class _ViewServicesState extends State<ViewServices> {
  _ViewServicesState() {
    viewReply();
  }

  List<Map<String, String>> bookings = [];

  Future<void> viewReply() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/view_assigned_booking_Staff/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsonData = json.decode(data.body);

      if (jsonData['status'] == 'ok') {
        setState(() {
          bookings = List<Map<String, String>>.from(
            jsonData['data'].map(
              (item) => {
                'id': item['id'].toString(),
                'date': item['date'].toString(),
                'user_name': item['user_name'].toString(),
                'contact_no': item['user_contact_no'].toString(),
                'place': item['user_place'].toString(),
                'category': item['CATAGORY'].toString(),
                'shop': item['SHOP'].toString(),
                'status': item['statuss'].toString(),
              },
            ),
          );
        });
      }
    } catch (e) {
      print("Error: " + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HomeScreen(title: "home"),
              ),
            );
          },
        ),
        backgroundColor: Colors.orange,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          var booking = bookings[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              leading: Icon(Icons.calendar_today, color: Colors.orange),
              title: Text(
                booking['user_name']!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.phone, size: 16, color: Colors.grey),
                      SizedBox(width: 5),
                      Text(booking['contact_no']!),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 5),
                      Text(booking['place']!),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.store, size: 16, color: Colors.grey),
                      SizedBox(width: 5),
                      Text(booking['shop']!),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.category, size: 16, color: Colors.grey),
                      SizedBox(width: 5),
                      Text(booking['category']!),
                    ],
                  ),
                ],
              ),
              trailing: booking['status'] == 'pending'
                  ? ElevatedButton(
                      onPressed: () async {
                        SharedPreferences sh =
                            await SharedPreferences.getInstance();
                        String url = sh.getString('url').toString();
                        String lid = sh.getString('lid').toString();
                        final urls = Uri.parse('$url/staff_update_status/');
                        try {
                          final response = await http.post(
                            urls,
                            body: {"bid": booking['id']!, 'lid': lid},
                          );
                          if (response.statusCode == 200) {
                            if (jsonDecode(response.body)['status'] == 'ok') {
                              Fluttertoast.showToast(msg: 'Updated booking');
                              viewReply();
                            } else {
                              Fluttertoast.showToast(msg: 'Update failed');
                            }
                          } else {
                            Fluttertoast.showToast(msg: 'Network Error');
                          }
                        } catch (e) {
                          Fluttertoast.showToast(msg: e.toString());
                        }
                      },
                      child: Text("Update"),
                    )
                  : Icon(Icons.check_circle, color: Colors.orange),
            ),
          );
        },
      ),
    );
  }
}
