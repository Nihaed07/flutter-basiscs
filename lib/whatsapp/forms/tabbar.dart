import 'package:demo/text/mouse.dart';
import 'package:demo/text/signup.dart';
import 'package:demo/whatsapp/chats.dart';
import 'package:demo/whatsapp/forms/flight.dart';
import 'package:flutter/material.dart';


class Tabbar extends StatefulWidget {
  const Tabbar({super.key});

  @override
  State<Tabbar> createState() => _TabbarState();
}

class _TabbarState extends State<Tabbar> {
  List<Map<String, dynamic>> tabs = [
    {"icons": Icons.flight_takeoff, "text": "Flight", "pages": Flight()},
    {"icons": Icons.home_repair_service, "text": "My trips", "pages": chats()},
    {"icons": Icons.check_circle, "text": "check in", "pages": signup()},
    {"icons": Icons.flight, "text": "Flight status", "pages": mouse()}
  ];

  
  int selectindex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        body: (tabs[selectindex]["pages"]),
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.flight,
                color: Colors.white,
              ),
              SizedBox(
                
                width: 10,
              ),
              Text(
                "Flight booking",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),

          backgroundColor: Color.fromARGB(230, 0, 0, 0),
          // titleTextStyle: TextStyle(color: Colors.white),
          leadingWidth: double.infinity,
          bottom: TabBar(
            labelStyle: TextStyle(color: Colors.white),
            unselectedLabelColor: const Color.fromARGB(178, 158, 158, 158),
            // isScrollable: true,
            onTap: (index) {
              setState(() {
                selectindex = index;
              });
            },
            tabs: List.generate(tabs.length, (index) {
              return Tab(
                icon: Icon(tabs[index]["icons"]),
                text: (tabs[index]["text"]),
                // child: Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Icon(tabs[index]["icons"]),
                //     SizedBox(
                //       width: 10,
                //     ),
                //     Text(tabs[index]["text"])
                //   ],
                // ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
