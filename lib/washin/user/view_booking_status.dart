import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
// import 'package:myapp/temp/temp/pages/home_page.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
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
        primarySwatch: Colors.orange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const UserViewBookingStatus(title: 'View Reply'),
    );
  }
}

class UserViewBookingStatus extends StatefulWidget {
  const UserViewBookingStatus({super.key, required this.title});

  final String title;

  @override
  State<UserViewBookingStatus> createState() => _UserViewBookingStatusState();
}

class _UserViewBookingStatusState extends State<UserViewBookingStatus> {
  TextEditingController paymentController = new TextEditingController();
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();
    viewReply();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  Future<void> _handlePaymentSuccess(PaymentSuccessResponse response) async {
    _sendData();
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Fluttertoast.showToast(msg: 'Payment Failed');
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(msg: 'External Wallet Used');
  }

  Future<void> _openCheckout(String amount) async {
    int am = int.parse(amount) * 100;
    var options = {
      'key': 'rzp_test_HKCAwYtLt0rwQe',
      'amount': am,
      'name': 'Payment',
      'description': 'Service Payment',
      'prefill': {'contact': '9747360170', 'email': 'tlikhil@gmail.com'},
      'external': {'wallets': ['paytm']},
    };
    _razorpay.open(options);
  }

  List<String> ids = [];
  List<String> dates = [];
  List<String> amounts = [];
  List<String> statuses = [];
  List<String> serviceNames = [];

  String amount123="";

  Future<void> viewReply() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = '${sh.getString('url')}/user_view_booking_status/';
      String lid = sh.getString('lid') ?? '';
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsonData = json.decode(data.body);

      if (jsonData['status'] == 'ok') {
        var arr = jsonData['data'];
        setState(() {
          ids = arr.map<String>((item) => item['id'].toString()).toList();
          dates = arr.map<String>((item) => item['date'].toString()).toList();
          amounts = arr.map<String>((item) => item['charge'].toString()).toList();
          statuses = arr.map<String>((item) => item['statuss'].toString()).toList();
          serviceNames = arr.map<String>((item) => item['service_name'].toString()).toList();
        });
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => UserNewHome()),
            );
          },
        ),
        backgroundColor: Colors.orange,
        title: Text(widget.title, style: TextStyle(color: Colors.white)),
      ),
      body: ids.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: ids.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 6,
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: Icon(Icons.receipt_long, color: Colors.orange),
              title: Text(
                serviceNames[index],
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5),
                  Text("Date: ${dates[index]}", style: TextStyle(color: Colors.black54)),
                  Text("Amount: ₹${amounts[index]}", style: TextStyle(color: Colors.black54)),
                  Text("Status: ${statuses[index]}",
                      style: TextStyle(
                        color: statuses[index] == 'approved' ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      )),
                ],
              ),
              trailing: statuses[index] == 'approved'
                  ? ElevatedButton.icon(
                onPressed: () async {
                  SharedPreferences sh = await SharedPreferences.getInstance();
                  sh.setString('bid', ids[index]).toString();
                  _openCheckout(amounts[index]);

                  amount123=amounts[index];


                },
                icon: Icon(Icons.payment, color: Colors.white),

                label: Text("Pay"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              )
                  : Icon(Icons.lock, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
  void _sendData() async {
    String payment = paymentController.text.trim();

    // if (payment.isEmpty) {
    //   Fluttertoast.showToast(
    //     msg: "Please enter your feedback",
    //     toastLength: Toast.LENGTH_SHORT,
    //     gravity: ToastGravity.CENTER,
    //     backgroundColor: Colors.red,
    //     textColor: Colors.white,
    //   );
    //   return;
    // }

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? "";
    String bid = sh.getString('bid') ?? "";

    final Uri uri = Uri.parse('$url/user_makepayment/');

    try {
      final response = await http.post(uri, body: {
        "amount": amount123,
        "bid": bid,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(
            msg: 'Payment Successfully Completed',
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );
          Navigator.push(context, MaterialPageRoute(builder: (context) => ViewReply()));
        } else {
          Fluttertoast.showToast(msg: 'Submission Failed', backgroundColor: Colors.red, textColor: Colors.white);
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error', backgroundColor: Colors.orange, textColor: Colors.white);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}", backgroundColor: Colors.red, textColor: Colors.white);
    }
  }

}

