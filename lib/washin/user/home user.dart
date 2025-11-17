import 'dart:convert';
import 'package:demo/washin/user/change_password.dart';
import 'package:demo/washin/user/send_feedback.dart';
import 'package:demo/washin/user/view_profile.dart';
import 'package:demo/washin/user/view_reply.dart';
import 'package:demo/washin/user/view_service.dart';
import 'package:demo/washin/user/view_working_status.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:myapp/staff/view_assighned_booking.dart';
// import 'package:myapp/staff/view_profile.dart';
// import 'package:myapp/temp/temp/auth/auth_page_check.dart';
// import 'package:myapp/temp/temp/auth/login_page.dart';
// import 'package:myapp/user/change_password.dart';
// import 'package:myapp/user/make_payment.dart';
// import 'package:myapp/user/send_complaint.dart';
// import 'package:myapp/user/send_feedback.dart';
// import 'package:myapp/user/view_nearby_shop.dart';
// import 'package:myapp/user/view_profile.dart';
// import 'package:myapp/user/view_reply.dart';
// import 'package:myapp/user/view_service.dart';
// import 'package:myapp/user/view_booking_status.dart';
// import 'package:myapp/user/view_working_status.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'chat_bot.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WASH IN',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const UserNewHome(),
    );
  }
}

class UserNewHome extends StatefulWidget {
  const UserNewHome({super.key});

  @override
  State<UserNewHome> createState() => _UserNewHomeState();
}

class _UserNewHomeState extends State<UserNewHome> {
  _UserNewHomeState() {
    _send_data();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WASH IN'),
        backgroundColor: Colors.orangeAccent,
        elevation: 0,
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.notifications),
          //   onPressed: () {
          //     // Notification action
          //   },
          // ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: _buildBody(context),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     // Add action
      //   },
      //   backgroundColor: Colors.blueAccent,
      //   child: const Icon(Icons.add),
      // ),
    );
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

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.orange),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(user_photo_), // Add your logo
                ),
                const SizedBox(height: 10),
                Text(
                  'Welcome,${user_name_}!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  user_email_,
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          // ListTile(
          //   leading: const Icon(Icons.chat),
          //   title: const Text('Chatbot'),
          //   onTap: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //         builder: (context) => ChatScreen(title: 'Chatbot',),
          //       ),
          //     );
          //   },
          // ),
          ListTile(
            leading: const Icon(Icons.password),
            title: const Text('change password'),
            onTap: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) =>
              //         ChangePassword(title: 'change password'),
              //   ),
              // );
            },
          ),

          ListTile(
            leading: const Icon(Icons.replay),
            title: const Text('View Reply '),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ViewReplyPage(title: 'ViewReply'),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.add_card_outlined),
            title: const Text('Send Complaint '),
            onTap: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => SendComplaint(title: 'Send Complaint.'),
              //   ),
              // );
            },
          ),

          ListTile(
            leading: const Icon(Icons.feedback),
            title: const Text('Send Feedback '),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SendFeedback(title: 'Send Feedback.'),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => const AuthPageCheck()),
              // );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'HOME',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildUsersGridItem(context),
                _buildOrdersGridItem(context),
                _buildAnalyticsGridItem(context),
                _buildSettingsGridItem(context),
                _buildPaymentGridItem(context),
                _buildFeedbackGridItem(context),
              ],
            ),
          ),

          SizedBox(width: 20),

          Center(
            child: ElevatedButton.icon(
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
          ),
        ],
      ),
    );
  }

  Widget _buildUsersGridItem(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => ViewProfilePage(title: '')),
          // );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 40, color: Colors.orangeAccent),
            const SizedBox(height: 10),
            const Text(
              'view profile',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersGridItem(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Chat_bot(title: 'Chatbot')),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat, size: 40, color: Colors.orangeAccent),
            const SizedBox(height: 10),
            const Text(
              'Chatbot',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticsGridItem(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => nearby_shop()),
          // );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shop, size: 40, color: Colors.orangeAccent),
            const SizedBox(height: 10),
            const Text(
              'view nearby shop',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsGridItem(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ViewServicesPage(title: 'ViewServicesPage'),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.home_repair_service,
              size: 40,
              color: Colors.orangeAccent,
            ),
            const SizedBox(height: 10),
            const Text(
              'services',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentGridItem(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          // Navigator.push(
          //   context,
          //   // MaterialPageRoute(
          //   //   builder: (context) =>
          //   //       UserViewBookingStatus(title: 'Booking Status'),
          //   // ),
          // );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.remove_red_eye, size: 40, color: Colors.orange),
            const SizedBox(height: 10),
            const Text(
              'View Booking',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedbackGridItem(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ViewWorkingStatus(title: 'Working Status'),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.remove_red_eye_outlined, size: 40, color: Colors.orange),
            const SizedBox(height: 10),
            const Text(
              'Working Status',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
