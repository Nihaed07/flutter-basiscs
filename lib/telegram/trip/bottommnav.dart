// import 'package:demo/trip/Expense.dart';
import 'package:demo/telegram/trip/Expense.dart';
import 'package:demo/telegram/trip/settings.dart';
import 'package:demo/telegram/trip/triphome.dart';
// import 'package:demo/trip/settings.dart';
// import 'package:demo/trip/triphome.dart';
import 'package:demo/whatsapp/bottomnav.dart';
import 'package:flutter/material.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

int SelectIndex = 0;

class _BottomnavState extends State<Bottomnav> {
  List<Widget> pages = [Triphome(), Expense(), Settings()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[SelectIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            SelectIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, color: Colors.black),
            label: 'Home',
            backgroundColor: Color.fromARGB(255, 0, 16, 15),
          ),

          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(255, 0, 16, 15),

            icon: Icon(Icons.attach_money_outlined, color: Colors.black),
            label: 'Expensess',
          ),
          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(255, 0, 16, 15),

            icon: Icon(Icons.settings_outlined, color: Colors.black),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
