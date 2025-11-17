import 'dart:convert';
import 'package:demo/washin/user/home%20user.dart';
import 'package:flutter/material.dart';
// import 'package:myapp/user/home%20user.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const nearby_shop());
}

class nearby_shop extends StatelessWidget {
  const nearby_shop({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nearby Shops',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const ViewNearbyShop(title: 'Nearby Shops'),
    );
  }
}

class ViewNearbyShop extends StatefulWidget {
  const ViewNearbyShop({super.key, required this.title});
  final String title;

  @override
  State<ViewNearbyShop> createState() => _ViewNearbyShopState();
}

class _ViewNearbyShopState extends State<ViewNearbyShop> {
  List<Map<String, String>> shopData = [];

  _ViewNearbyShopState() {
    fetchShops();
  }

  Future<void> fetchShops() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String baseUrl = sh.getString('url').toString();
      String imgurl = sh.getString('imgurl').toString();
      String url = '$baseUrl/view_nearbyshop_user/';

      var response = await http.post(Uri.parse(url), body: {});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, String>> tempList = [];

        for (var shop in jsonData["data"]) {
          tempList.add({
            "id": shop['id'].toString(),
            "name": shop['name'].toString(),
            "email": shop['email'].toString(),
            "contact": shop['contact_no'].toString(),
            "photo": imgurl + shop['photo'].toString(),
            "place": shop['place'].toString(),
            "district": shop['district'].toString(),
            "post": shop['post'].toString(),
            "pin": shop['pin'].toString(),
          });
        }

        setState(() {
          shopData = tempList;
        });
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => UserNewHome()),
            );
          },
        ),
        backgroundColor: Color(0xFFFF5A00),
        title: Text(
          widget.title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        elevation: 6,
      ),
      body: shopData.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              physics: BouncingScrollPhysics(),
              itemCount: shopData.length,
              itemBuilder: (BuildContext context, int index) {
                var shop = shopData[index];

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(shop["photo"]!),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                shop["name"]!,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.email,
                                    size: 18,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    shop["email"]!,
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.phone,
                                    size: 18,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    shop["contact"]!,
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on,
                                    size: 18,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    "${shop["place"]}, ${shop["district"]}",
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
