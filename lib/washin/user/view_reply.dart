import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF125262)),
        useMaterial3: true,
      ),
      home: const ViewReplyPage(title: 'View Reply'),
    );
  }
}

class ViewReplyPage extends StatefulWidget {
  const ViewReplyPage({super.key, required this.title});

  final String title;

  @override
  State<ViewReplyPage> createState() => _ViewReplyPageState();
}

class _ViewReplyPageState extends State<ViewReplyPage> {
  List<String> id_ = [];
  List<String> date_ = [];
  List<String> complaint_details_ = [];
  List<String> reply_ = [];
  List<String> status_ = [];

  _ViewReplyPageState() {
    viewreply();
  }

  Future<void> viewreply() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? "";
      String lid = sh.getString('lid') ?? "";
      String url = '$urls/view_reply_user/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);

      if (jsondata['status'] == 'ok') {
        var arr = jsondata["data"];
        setState(() {
          id_ = arr.map<String>((item) => item['id'].toString()).toList();
          date_ = arr.map<String>((item) => item['date'].toString()).toList();
          complaint_details_ =
              arr.map<String>((item) => item['complaint_details'].toString()).toList();
          reply_ = arr.map<String>((item) => item['reply'].toString()).toList();
          status_ = arr.map<String>((item) => item['status'].toString()).toList();
        });
      } else {
        Fluttertoast.showToast(msg: "No replies found.");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          color: Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MyApp()),
            );
          },
        ),
        backgroundColor: Color(0xFFFF5B00),
        title: Text(widget.title, style: TextStyle(color: Colors.white)),
        elevation: 4,
      ),
      body: id_.isEmpty
          ? Center(
        child: Text(
          "No Replies Available",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
        ),
      )
          : ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: id_.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow(Icons.calendar_today, "Date", date_[index]),
                    Divider(),
                    _buildInfoRow(Icons.message, "Complaint", complaint_details_[index]),
                    Divider(),
                    _buildInfoRow(Icons.reply, "Reply", reply_[index]),
                    Divider(),
                    _buildStatus(status_[index]),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Color(0xFFFF5B00), size: 22),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            "$label: $value",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  Widget _buildStatus(String status) {
    Color color = status == "Pending" ? Colors.orange : Colors.green;
    return Row(
      children: [
        Icon(Icons.info, color: color, size: 22),
        SizedBox(width: 10),
        Text(
          "Status: $status",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}
