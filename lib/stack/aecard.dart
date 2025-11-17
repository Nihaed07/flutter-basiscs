import 'package:flutter/material.dart';

class ae extends StatefulWidget {
  const ae({super.key});

  @override
  State<ae> createState() => _aeState();
}

class _aeState extends State<ae> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 800,
        width: 800,
        color: const Color.fromARGB(255, 16, 15, 12),
        child: Center(
            child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color.fromARGB(255, 16, 15, 12),
              image: DecorationImage(
                  image: AssetImage('assets/images/s-l1600.webp'),
                  fit: BoxFit.cover)),
          height: 350,
          width: 600,
          child: Row(children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Image(
                      height: 50,
                      width: 50,
                      image: AssetImage('assets/images/chip.png')),
                )
              ],
            )
          ]),
        )),
      ),
    );
    ;
  }
}
