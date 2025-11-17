import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          // child: Icon(Icons.recycling, color: Colors.green, size: 150),
          // height: double.infinity,
          // width: double.infinity,
          // color: Colors.white,
          child: Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(
              // color: const Color.fromARGB(0, 255, 255, 255),
              image: DecorationImage(
                image: AssetImage(
                  ('assets/images/Selection.png'),

                  // 'assets/images/ChatGPT_Image_Oct_23__2025__12_00_45_PM-removebg-preview.png',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
