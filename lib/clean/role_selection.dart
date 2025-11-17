import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RoleSelection extends StatefulWidget {
  const RoleSelection({super.key});

  @override
  State<RoleSelection> createState() => _RoleSelectionState();
}

class _RoleSelectionState extends State<RoleSelection> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Text(
                  'Choose Your Role',
                  style: TextStyle(
                    color: Colors.black,
                    // fontFamily: 'font2',
                    fontWeight: FontWeight.bold,
                    fontSize: 50,
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 28),
                child: Text(
                  "Select the role that best describes how you'll",
                  style: TextStyle(fontSize: 22),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 28),
                child: Text(
                  "use CleanConnect to help us tailor your",
                  style: TextStyle(fontSize: 22),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 28),
                child: Text("experience.", style: TextStyle(fontSize: 22)),
              ),
            ),
            SizedBox(height: 30),
            InkWell(
              onTap: () {},
              child: Icon(
                Icons.group_outlined,
                color: const Color.fromARGB(255, 13, 135, 13),
                size: 100,
              ),
            ),
            Text(
              'User',
              style: TextStyle(
                color: Colors.black,
                // fontFamily: 'font2',
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 28),
              child: Text(
                "Request garbage pickups and track your ",
                style: TextStyle(fontSize: 22),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 40),
              child: Text(
                "environmental contributions.",
                style: TextStyle(fontSize: 22),
              ),
            ),

            SizedBox(height: 30),
            InkWell(
              onTap: () {},
              child: Icon(
                Icons.local_shipping_outlined,
                color: const Color.fromARGB(255, 13, 135, 13),
                size: 100,
              ),
            ),
            Text(
              'Collector',
              style: TextStyle(
                color: Colors.black,
                // fontFamily: 'font2',
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 28),
              child: Text(
                "Manage pickup requests, collect waste, and",
                style: TextStyle(fontSize: 22),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 40),
              child: Text(
                "contribute to a cleaner city.",
                style: TextStyle(fontSize: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
