import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'edit_profile.dart';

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
      home: const ViewProfilePage(title: 'View Profile'),
    );
  }
}

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key, required this.title});

  final String title;

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage> {
  _ViewProfilePageState() {
    _send_data();
  }

  String user_name_ = "user_name";
  String user_email_ = "user_email";
  String user_contact_no_ = "user_contact_no";
  String user_place_ = "user_place";
  String user_post_ = "user_post_";
  String user_district_ = "user_district";
  String user_pin_ = "user_pin";
  String user_photo_ = "";

  void _send_data() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String imgurl = sh.getString('imgurl').toString();

    final urls = Uri.parse('$url/view_profile_user/');
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String user_name = jsonDecode(response.body)['user_name'].toString();
          String user_contact_no = jsonDecode(
            response.body,
          )['user_contact_no'].toString();
          String user_email = jsonDecode(
            response.body,
          )['user_email'].toString();
          String user_place = jsonDecode(
            response.body,
          )['user_place'].toString();
          String user_post = jsonDecode(response.body)['user_post'].toString();
          String user_district = jsonDecode(
            response.body,
          )['user_district'].toString();
          String user_pin = jsonDecode(response.body)['user_pin'].toString();
          String user_photo =
              imgurl + jsonDecode(response.body)['user_photo'].toString();

          setState(() {
            user_name_ = user_name;
            user_email_ = user_email;
            user_contact_no_ = user_contact_no;
            user_place_ = user_place;
            user_post_ = user_post;
            user_district_ = user_district;
            user_pin_ = user_pin;
            user_photo_ = user_photo;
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

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // User Profile Picture
                Center(
                  child: CircleAvatar(
                    radius: 80,
                    backgroundImage: NetworkImage(user_photo_),
                  ),
                ),

                // Image(image: NetworkImage(user_photo_),height: 200,width: 200,),
                SizedBox(height: 20),
                // User Details
                _buildProfileDetail(Icons.person, "Name", user_name_),
                _buildProfileDetail(Icons.email, "Email", user_email_),
                _buildProfileDetail(Icons.phone, "Phone", user_contact_no_),
                _buildProfileDetail(Icons.location_on, "Place", user_place_),
                _buildProfileDetail(Icons.home, "Post", user_post_),
                _buildProfileDetail(
                  Icons.location_city,
                  "District",
                  user_district_,
                ),
                _buildProfileDetail(Icons.pin_drop, "Pin Code", user_pin_),
                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 5,
                      ),
                      onPressed: () {
                      //  Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builde r: (context) => MyEditPage(title: 'title'),
                      //     ),
                      //   );
                      },
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: Colors.white),
                          SizedBox(width: 10),
                          Text(
                            "Edit Profile",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper method to build profile detail card with an icon
  Widget _buildProfileDetail(IconData icon, String title, String value) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          value.isNotEmpty ? value : "Not available",
          style: TextStyle(color: Colors.grey[700]),
        ),
      ),
    );
  }
}
