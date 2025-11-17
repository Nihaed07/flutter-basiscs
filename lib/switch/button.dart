import 'package:flutter/material.dart';

class button extends StatefulWidget {
  const button({super.key});

  @override
  State<button> createState() => _buttonState();
}

class _buttonState extends State<button> {
  List<bool> Toogle = [false, true];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(163, 244, 67, 54),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 600,
          ),
          ToggleButtons(
              borderRadius: BorderRadius.circular(30),
              selectedBorderColor: Colors.black,
              borderColor: Colors.red,
              children: [
                Icon(Icons.thumb_up_alt_outlined),
                Icon(Icons.thumb_down_alt_outlined)
              ],
              isSelected: Toogle)
          // Container(
          //   height: double.infinity,
          //   width: double.infinity,
          //   color: Colors.black,
          //   child: ToggleButtons(children: [
          //     // Text(
          //     //   "hello",
          //     //   style: TextStyle(color: Colors.white),
          //     // )
          //     Icon(Icons.thumb_up_alt_outlined),
          //     Icon(Icons.thumb_down_alt_outlined),
          //   ], isSelected: Toogle),
          // ),
        ],
      ),
    );
  }
}
