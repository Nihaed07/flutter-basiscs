import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.green[100],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  image: DecorationImage(
                    image: AssetImage('assets/images/Selection.png'),
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text(
                  "Let's make your city ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                    // fontFamily: 'font2',
                  ),
                ),
              ),
            ),
            Text(
              "cleaner. ",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 40,
                // fontFamily: 'font2',
              ),
            ),
            SizedBox(height: 40),
            InkWell(
              onTap: () {},
              child: Container(
                child: Center(
                  child: Text(
                    'Get Started',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),
                  ),
                ),
                height: 50,
                width: 350,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 13, 135, 13),
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
