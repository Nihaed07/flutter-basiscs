import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
// import '../temp/temp/pages/bottom_nav.dart';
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
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFFFF5B00)),
        useMaterial3: true,
      ),
      home: const ViewWorkingStatus(title: 'View Reply'),
    );
  }
}

class ViewWorkingStatus extends StatefulWidget {
  const ViewWorkingStatus({super.key, required this.title});
  final String title;

  @override
  State<ViewWorkingStatus> createState() => _ViewWorkingStatusState();
}

class _ViewWorkingStatusState extends State<ViewWorkingStatus> {
  _ViewWorkingStatusState() {
    viewstatus();
  }

  List<String> id_ = [];
  List<String> date_ = [];
  List<String> STAFF_ = [];
  List<String> BOOKING_ = [];
  List<String> status_ = [];
  List<String> bname_ = [];

  Future<void> viewstatus() async {
    List<String> id = [];
    List<String> date = [];
    List<String> STAFF = [];
    List<String> BOOKING = [];
    List<String> status = [];
    List<String> bname = [];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String url = '$urls/view_working_status_user/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];
      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date'].toString());
        STAFF.add(arr[i]['STAFF'].toString());
        BOOKING.add(arr[i]['BOOKING'].toString());
        status.add(arr[i]['status'].toString());
        bname.add(arr[i]['BOOKINGname'].toString());
      }

      setState(() {
        id_ = id;
        date_ = date;
        STAFF_ = STAFF;
        BOOKING_ = BOOKING;
        status_ = status;
        bname_ = bname;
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
                MaterialPageRoute(
                  builder: (context) => UserNewHome(),
                ),
              );
            },
          ),
          backgroundColor: Colors.orange,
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
                      leading: Icon(Icons.book, color: Colors.orange),
                      title: Text(
                        "Category: ${bname_[index]}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ListTile(
                      leading: Icon(Icons.date_range, color: Colors.orange),
                      title: Text(
                        "Date: ${date_[index]}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ListTile(
                      leading: Icon(Icons.person, color: Colors.orange),
                      title: Text(
                        "Staff: ${STAFF_[index]}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ListTile(
                      leading: Icon(Icons.book, color: Colors.orange),
                      title: Text(
                        "Booking: ${BOOKING_[index]}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ListTile(
                      leading: Icon(
                        status_[index].toLowerCase() == "completed"
                            ? Icons.check_circle
                            : Icons.pending_actions,
                        color: status_[index].toLowerCase() == "completed"
                            ? Colors.green
                            : Colors.orange,
                      ),
                      title: Text(
                        "Status: ${status_[index]}",
                        style: TextStyle(fontWeight: FontWeight.bold),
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
