import 'package:flutter/material.dart';

class stack_2 extends StatefulWidget {
  const stack_2({super.key});

  @override
  State<stack_2> createState() => _stack_2State();
}

class _stack_2State extends State<stack_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Container(
        height: 600,
        width: 600,
        color: Colors.white,
        child: Stack(alignment: Alignment.center, children: [
          Container(
            height: 500,
            width: 500,
            color: Colors.red,
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              height: 400,
              width: 400,
              // color: Colors.black,
              decoration:
                  BoxDecoration(color: Colors.black, shape: BoxShape.circle),
            ),
          ),
          Positioned(
            top: 100,
            left: 100,
            child: Container(
              height: 300,
              width: 300,
              color: Colors.purple,
            ),
          )
        ]),
      )),
    );
  }
}
