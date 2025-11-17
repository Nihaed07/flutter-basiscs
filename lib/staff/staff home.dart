import 'dart:convert';
import 'package:demo/staff/view_assighned_booking.dart';
import 'package:demo/staff/view_profile.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';
// import 'package:myapp/staff/change_password.dart';
// import 'package:myapp/staff/view_assighned_booking.dart';
// import 'package:myapp/staff/view_profile.dart';
// import 'package:myapp/temp/temp/auth/login_page.dart';
// import 'package:myapp/user/edit_profile.dart';
// import 'package:myapp/user/change_password.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const homepagestaff());
}

class homepagestaff extends StatelessWidget {
  const homepagestaff({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
        useMaterial3: true,
      ),
      home: const HomeScreen(title: 'Dashboard'),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _send_data();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: Text(widget.title, style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(photo_),
                  ),
                  SizedBox(height: 16),
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    elevation: 4,
                    child: ListTile(
                      leading: Icon(Icons.person, color: Colors.orangeAccent),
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
                      leading: Icon(Icons.email, color: Colors.orangeAccent),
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
                      leading: Icon(Icons.phone, color: Colors.orangeAccent),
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
                      leading: Icon(Icons.home, color: Colors.orangeAccent),
                      title: Text("Address"),
                      subtitle: Text("$place_, $post_, $pin_, $district_"),
                    ),
                  ),
                ],
              ),
            ),
          ),

          ElevatedButton.icon(
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => LoginPage(showLoginPage: () {}),
              //   ),
              // );
            },
            icon: Icon(Icons.logout),
            label: Text("Logout"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              textStyle: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.orangeAccent),
              accountName: Text(name_, style: TextStyle(fontSize: 18)),
              accountEmail: Text(email_),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(photo_),
              ),
            ),
            _buildDrawerItem(Icons.home, "Home", () {
              // Navigator.pop(context);
            }),
            _buildDrawerItem(Icons.person, "Profile", () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StaffViewProfilePage(title: 'profile'),
                ),
              );
            }),
            _buildDrawerItem(
              Icons.remove_red_eye_outlined,
              "View Bookings",
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ViewReply()),
                );
              },
            ),
            _buildDrawerItem(Icons.password, "Change Password", () {
              // Navigator.push(context, MaterialPageRoute(builder: (context) => chagep(title: "title")));
            }),
            // _buildDrawerItem(Icons.password, "staff_change_password", () {}),
            _buildDrawerItem(Icons.exit_to_app, "Logout", () {
              // Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(showLoginPage: () {  },)));
            }),
          ],
        ),
      ),
    );
  }

  // Widget _buildGridItem(IconData icon, String title, VoidCallback onTap) {
  //   return GestureDetector(
  //     onTap: onTap,
  //     child: Card(
  //       elevation: 4,
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  //       child: Column(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Icon(icon, size: 50, color: Colors.teal),
  //           SizedBox(height: 10),
  //           Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
  //   return ListTile(
  //     leading: Icon(icon),
  //     title: Text(title),
  //     onTap: onTap,
  //   );
  // }

  Widget _buildCardItem(IconData icon, String title, VoidCallback onTap) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: EdgeInsets.all(20),
        child: ListTile(
          leading: Icon(icon, size: 30, color: Colors.orangeAccent),
          title: Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(leading: Icon(icon), title: Text(title), onTap: onTap);
  }

  // Widget _buildCardItem(IconData icon, String title, VoidCallback onTap) {
  //   return Card(
  //     elevation: 4,
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  //     child: ListTile(
  //       leading: Icon(icon, size: 40, color: Colors.teal),
  //       title: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
  //       onTap: onTap,
  //     ),
  //   );
  // }
  //
  // Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
  //   return ListTile(
  //     leading: Icon(icon),
  //     title: Text(title),
  //     onTap: onTap,
  //   );
  // }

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
