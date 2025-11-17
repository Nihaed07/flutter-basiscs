// // import 'package:clinicpharma/homenew.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home user.dart';
//
// // import 'sendcomplaint.dart';
// void main() {
//   runApp(const ViewReply());
// }
//
// class ViewReply extends StatelessWidget {
//   const ViewReply({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Reply',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const userviewpayment(title: 'View Reply'),
//     );
//   }
// }
//
// class userviewpayment extends StatefulWidget {
//   const userviewpayment({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<userviewpayment> createState() => _userviewpaymentState();
// }
//
// class _userviewpaymentState extends State<userviewpayment> {
//
//   _userviewpaymentState(){
//     viewreply();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> service_name_= <String>[];
//   List<String> date_= <String>[];
//   List<String> status_= <String>[];
//   List<String> amount_= <String>[];
//
//   Future<void> viewreply() async {
//     List<String> id = <String>[];
//     List<String> service_name = <String>[];
//     List<String> date = <String>[];
//     List<String> status = <String>[];
//     List<String> amount = <String>[];
//
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/user_view_payment/';
//
//       var data = await http.post(Uri.parse(url), body: {
//
//         'lid':lid
//
//       });
//       var jsondata = json.decode(data.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr.length);
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         service_name.add(arr[i]['service_name'].toString());
//         date.add(arr[i]['date'].toString());
//         status.add(arr[i]['statuss'].toString());
//         amount.add(arr[i]['amount'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         service_name_ = service_name;
//         amount_ = amount;
//         date_ = date;
//         status_ = status;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//       //there is error during converting file image to base64 encoding.
//     }
//   }
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//
//
//
//     return WillPopScope(
//         onWillPop: () async{ return true; },
//         child: Scaffold(
//           appBar: AppBar(
//             leading: BackButton( onPressed:() {
//
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => HomeNewPage(title: '',)),);
//
//             },),
//             backgroundColor: Theme.of(context).colorScheme.primary,
//             title: Text(widget.title),
//           ),
//           body: ListView.builder(
//             physics: BouncingScrollPhysics(),
//             // padding: EdgeInsets.all(5.0),
//             // shrinkWrap: true,
//             itemCount: id_.length,
//             itemBuilder: (BuildContext context, int index) {
//               return ListTile(
//                 onLongPress: () {
//                   print("long press" + index.toString());
//                 },
//                 title: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Column(
//                       children: [
//                         Card(
//                           child:
//                           Row(
//                               children: [
//                                 Column(
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.all(5),
//                                       child: Text(service_name_[index]),
//                                     ),
//                                     Padding(
//                                       padding: EdgeInsets.all(5),
//                                       child: Text(amount_[index]),
//                                     ),    Padding(
//                                       padding: EdgeInsets.all(5),
//                                       child: Text(date_[index]),
//                                     ),  Padding(
//                                       padding: EdgeInsets.all(5),
//                                       child: Text(status_[index]),
//                                     ),
//                                   ],
//                                 ),
//
//                               ]
//                           ),
//
//                           elevation: 8,
//                           margin: EdgeInsets.all(10),
//                         ),
//                       ],
//                     )),
//               );
//             },
//           ),
//           // child: Icon(Icons.plus_one),
//         ));
//
//
//
//   }
//
// }


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
// import 'package:myapp/temp/temp/pages/home_page.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'home user.dart';

void main() {
  runApp(const ViewReply());
}

class ViewReply extends StatelessWidget {
  const ViewReply({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Reply',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF125262)),
        useMaterial3: true,
      ),
      home: const UserViewPayment(title: 'View Payments'),
    );
  }
}

class UserViewPayment extends StatefulWidget {
  const UserViewPayment({super.key, required this.title});
  final String title;

  @override
  State<UserViewPayment> createState() => _UserViewPaymentState();
}

class _UserViewPaymentState extends State<UserViewPayment> {
  _UserViewPaymentState() {
    viewReply();
  }

  List<String> id_ = [];
  List<String> service_name_ = [];
  List<String> date_ = [];
  List<String> status_ = [];
  List<String> amount_ = [];

  Future<void> viewReply() async {
    List<String> id = [];
    List<String> service_name = [];
    List<String> date = [];
    List<String> status = [];
    List<String> amount = [];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String url = '$urls/user_view_payment/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        service_name.add(arr[i]['service_name'].toString());
        date.add(arr[i]['date'].toString());
        status.add(arr[i]['statuss'].toString());
        amount.add(arr[i]['amount'].toString());
      }

      setState(() {
        id_ = id;
        service_name_ = service_name;
        amount_ = amount;
        date_ = date;
        status_ = status;
      });

      print(statuss);
    } catch (e) {
      print("Error: " + e.toString());
    }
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
                MaterialPageRoute(builder: (context) => MyApp()),
              );
            },
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title, style: TextStyle(color: Colors.white)),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: Icon(Icons.miscellaneous_services, color: Colors.blue),
                      title: Text(
                        "Service: ${service_name_[index]}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ListTile(
                      leading: Icon(Icons.attach_money, color: Colors.green),
                      title: Text(
                        "Amount: ₹${amount_[index]}",
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                    ),
                    ListTile(
                      leading: Icon(Icons.date_range, color: Colors.blueGrey),
                      title: Text(
                        "Date: ${date_[index]}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ListTile(
                      leading: Icon(
                        status_[index].toLowerCase() == "paid"
                            ? Icons.check_circle
                            : Icons.pending_actions,
                        color: status_[index].toLowerCase() == "paid"
                            ? Colors.green
                            : Colors.orange,
                      ),
                      title: Text(
                        "Status: ${status_[index]}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: status_[index].toLowerCase() == "paid"
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

