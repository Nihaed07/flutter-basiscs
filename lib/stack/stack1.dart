import 'package:flutter/material.dart';

class stack extends StatefulWidget {
  const stack({super.key});

  @override
  State<stack> createState() => _stackState();
}

class _stackState extends State<stack> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        
        child: Stack(
          children: [
            Container(
              height: 500,
              width: 500,
              color: Colors.purple,
            ),
             Container(
              height: 400,
              width: 400,
              color: Colors.red,
             ),
              Container(
              height: 300,
              width: 300,
              color: Colors.green,
              ),
               Container(
              height: 200,
              width: 200,
              color: Colors.blue,
               ),
                Container(
              height: 100,
              width: 100,
              color: Colors.yellow,
                ),
                 Container(
              height: 50,
              width: 50,
              color: Colors.pink,
                 ),
                  Container(
            height: 25,
            width: 25,
            color: Colors.white,
                  ),
          ],
        ),
      ),
    );
  }
}
