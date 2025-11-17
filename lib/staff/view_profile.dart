import 'package:demo/staff/staff%20home.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:myapp/staff/staff%20home.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewProfile());
}

class ViewProfile extends StatelessWidget {
  const ViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const StaffViewProfilePage(title: 'View Profile'),
    );
  }
}

class StaffViewProfilePage extends StatefulWidget {
  const StaffViewProfilePage({super.key, required this.title});

  final String title;

  @override
  State<StaffViewProfilePage> createState() => _StaffViewProfilePageState();
}

class _StaffViewProfilePageState extends State<StaffViewProfilePage> {
  _StaffViewProfilePageState() {
    _send_data();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(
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
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                CircleAvatar(radius: 60, backgroundImage: NetworkImage(photo_)),
                SizedBox(height: 16),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  elevation: 4,
                  child: ListTile(
                    leading: Icon(Icons.person, color: Colors.orange),
                    title: Text("Name"),
                    subtitle: Text(name_),
                  ),
                ),
                SizedBox(height: 10),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  elevation: 4,
                  child: ListTile(
                    leading: Icon(Icons.email, color: Colors.orange),
                    title: Text("Email"),
                    subtitle: Text(email_),
                  ),
                ),
                SizedBox(height: 10),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  elevation: 4,
                  child: ListTile(
                    leading: Icon(Icons.phone, color: Colors.orange),
                    title: Text("Phone"),
                    subtitle: Text(phone_),
                  ),
                ),
                SizedBox(height: 10),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  elevation: 4,
                  child: ListTile(
                    leading: Icon(Icons.home, color: Colors.orange),
                    title: Text("Address"),
                    subtitle: Text("$place_, $post_, $pin_, $district_"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String name_ = "";
  String dob_ = "";
  String gender_ = "";
  String email_ = "";
  String phone_ = "";
  String place_ = "";
  String post_ = "";
  String pin_ = "";
  String district_ = "";
  String photo_ = "";

  void _send_data() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String img = sh.getString('imgurl').toString();

    final urls = Uri.parse('$url/view_profile_staff/');
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            name_ = jsonDecode(response.body)['name'].toString();
            email_ = jsonDecode(response.body)['email'].toString();
            phone_ = jsonDecode(response.body)['contact_no'].toString();
            place_ = jsonDecode(response.body)['place'].toString();
            post_ = jsonDecode(response.body)['post'].toString();
            pin_ = jsonDecode(response.body)['pin'].toString();
            district_ = jsonDecode(response.body)['district'].toString();
            photo_ = img + jsonDecode(response.body)['photo'];
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}
