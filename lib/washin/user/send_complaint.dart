
// import 'dart:convert';
// import 'package:demo/user/home%20user.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:myapp/temp/temp/pages/home_page.dart';
// // import 'package:myapp/user/home%20user.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// // import 'package:validators/validators.dart';

// // import '../login.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
//         useMaterial3: true,
//       ),
//       home: const SendComplaint(title: 'Submit Complaint'),
//     );
//   }
// }

// class SendComplaint extends StatefulWidget {
//   const SendComplaint({super.key, required this.title});
//   final String title;

//   @override
//   State<SendComplaint> createState() => _SendComplaintState();
// }

// class _SendComplaintState extends State<SendComplaint> {
//   TextEditingController complaintDetailsController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title, style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.orange,
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.orange.shade300, Colors.deepOrange.shade700],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Card(
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//               elevation: 8,
//               child: Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text(
//                       "Submit Your Complaint",
//                       style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
//                     ),
//                     const SizedBox(height: 20),
//                     TextField(
//                       controller: complaintDetailsController,
//                       maxLines: 5,
//                       decoration: InputDecoration(
//                         labelText: "Type your complaint",
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: BorderSide(color: Colors.orange, width: 2),
//                         ),
//                         filled: true,
//                         fillColor: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: _sendData,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.orange,
//                         foregroundColor: Colors.white,
//                         padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                       ),
//                       child: Text("Submit", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _sendData() async {
//     String complaintDetails = complaintDetailsController.text.trim();

//     // **Validation 1: Check if the complaint is empty**
//     if (complaintDetails.isEmpty) {
//       Fluttertoast.showToast(
//         msg: "Please enter your complaint",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.CENTER,
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }

//     // **Validation 2: Check if complaint is too short**
//     if (complaintDetails.length < 10) {
//       Fluttertoast.showToast(
//         msg: "Complaint must be at least 10 characters long",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.CENTER,
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }

//     // **Validation 3: Check if complaint contains only special characters**
//     if (!complaintDetails.contains(RegExp(r'[a-zA-Z0-9]'))) {
//       Fluttertoast.showToast(
//         msg: "Complaint must contain valid words",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.CENTER,
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }

//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? "";
//     String lid = sh.getString('lid') ?? "";

//     // **Validation 4: Check if URL is valid**
//     if (url.isEmpty || !is(url)) {
//       Fluttertoast.showToast(
//         msg: "Invalid or missing server URL",
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }

//     // **Validation 5: Check if user is logged in (lid exists)**
//     if (lid.isEmpty) {
//       Fluttertoast.showToast(
//         msg: "User not logged in. Please log in again.",
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//       return;
//     }

//     final Uri uri = Uri.parse('$url/send_complaint_user/');

//     try {
//       final response = await http.post(uri, body: {
//         "complaint_details": complaintDetails,
//         "lid": lid,
//       });

//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           Fluttertoast.showToast(
//             msg: 'Complaint Submitted Successfully',
//             backgroundColor: Colors.green,
//             textColor: Colors.white,
//           );
//           Navigator.push(context, MaterialPageRoute(builder: (context) => UserNewHome()));
//         } else {
//           Fluttertoast.showToast(msg: 'Submission Failed', backgroundColor: Colors.red, textColor: Colors.white);
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error', backgroundColor: Colors.orange, textColor: Colors.white);
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Error: ${e.toString()}", backgroundColor: Colors.red, textColor: Colors.white);
//     }
//   }
// }
