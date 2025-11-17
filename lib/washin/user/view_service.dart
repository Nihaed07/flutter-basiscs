import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
// import 'package:myapp/temp/temp/pages/home_page.dart';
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
      title: 'View Services',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFFFF5B00)),
        useMaterial3: true,
      ),
      home: const ViewServicesPage(title: 'Available Services'),
    );
  }
}

class ViewServicesPage extends StatefulWidget {
  const ViewServicesPage({super.key, required this.title});
  final String title;

  @override
  State<ViewServicesPage> createState() => _ViewServicesPageState();
}

class _ViewServicesPageState extends State<ViewServicesPage> {
  List<String> id_ = [];
  List<String> service_name_ = [];
  List<String> charge_ = [];
  List<String> CATEGORY_ = [];
  List<String> SHOP_ = [];

  _ViewServicesPageState() {
    viewServices();
  }

  Future<void> viewServices() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? "";
      String lid = sh.getString('lid') ?? "";
      String url = '$urls/view_service_user/';

      var response = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        var arr = jsonData["data"];
        setState(() {
          id_ = arr.map<String>((item) => item['id'].toString()).toList();
          service_name_ = arr.map<String>((item) => item['service_name'].toString()).toList();
          charge_ = arr.map<String>((item) => item['charge'].toString()).toList();
          CATEGORY_ = arr.map<String>((item) => item['CATEGORY'].toString()).toList();
          SHOP_ = arr.map<String>((item) => item['SHOP'].toString()).toList();
        });
      } else {
        Fluttertoast.showToast(msg: "No services found.");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }

  Future<void> bookService(int index) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url') ?? "";
      String lid = sh.getString('lid') ?? "";
      var response = await http.post(Uri.parse('$url/book_service/'), body: {
        "service_id": id_[index],
        'lid': lid
      });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          sh.setString("lid", data['lid'].toString());
          Fluttertoast.showToast(msg: 'Service booked successfully!');
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => UserNewHome(),
          ));

        }
        else if(data['status'] == 'booked'){
          // Fluttertoast.showToast(msg: 'already booked.');

        }


        else {
          Fluttertoast.showToast(msg: 'Booking failed. Try again.');
        }
      } else {
        Fluttertoast.showToast(msg: 'already booked');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp()));
          },
        ),
        backgroundColor: Color(0xFFFF5B00),
        title: Text(
          widget.title,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        elevation: 6,
      ),
      body: id_.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 60, color: Colors.grey),
            SizedBox(height: 10),
            Text(
              "No Services Available",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: id_.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              shadowColor: Colors.black54,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow(Icons.miscellaneous_services_rounded, "Service", service_name_[index], Colors.blue),
                    Divider(),
                    _buildInfoRow(Icons.price_change_rounded, "Charge", "₹${charge_[index]}", Colors.green),
                    Divider(),
                    _buildInfoRow(Icons.category_rounded, "Category", CATEGORY_[index], Colors.orange),
                    Divider(),
                    _buildInfoRow(Icons.store_mall_directory_rounded, "Shop", SHOP_[index], Colors.purple),
                    SizedBox(height: 10),
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: () => bookService(index),
                        icon: Icon(Icons.book_online_rounded, color: Colors.white),
                        label: Text("Book Now", style: TextStyle(fontSize: 16, color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          backgroundColor: Color(0xFFFF5B00),
                          elevation: 4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, Color iconColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, size: 26),
        SizedBox(width: 12),
        Expanded(
          child: Text(
            "$label: $value",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
