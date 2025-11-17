import 'package:demo/whatsapp/chats.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class bottoomnav extends StatefulWidget {
  const bottoomnav({super.key});

  @override
  State<bottoomnav> createState() => _bottoomnavState();
}

class _bottoomnavState extends State<bottoomnav> {
  int selectIndex = 0;

  List<Widget> pages = [
    chats(),
    chats(),
    chats(),
    chats(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectIndex],
      bottomNavigationBar: BottomNavigationBar( 
          onTap: (index) {
            setState(() {
              selectIndex = index;
            });
          },
          currentIndex: selectIndex,
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.chat, color: Colors.white),
                label: 'Chats',
                backgroundColor: Color.fromARGB(255, 0, 16, 15)),
            BottomNavigationBarItem(
                icon: Icon(
                  FontAwesomeIcons.bullseye,
                  color: Colors.white,
                ),
                label: 'Status'),
            BottomNavigationBarItem(
                icon: Icon(FontAwesomeIcons.users, color: Colors.white),
                label: 'community'),
            BottomNavigationBarItem(
                icon: Icon(FontAwesomeIcons.phone, color: Colors.white),
                label: 'calls'),
          ]),
    );
  }
}
