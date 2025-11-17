import 'package:flutter/material.dart';

class mouse extends StatefulWidget {
  const mouse({super.key});

  @override
  State<mouse> createState() => _mouseState();
}

class _mouseState extends State<mouse> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                      'assets/images/WhatsApp Image 2025-08-30 at 10.18.13_24a66b9b.jpg'),
                  fit: BoxFit.cover),
              borderRadius: BorderRadius.circular(40),
              color: Colors.red,
            ),
            height: 750,
            width: 400,
            child: Column(children: [
              Center(
                child: Image(
                    height: 150,
                    width: 150,
                    image: AssetImage(
                        'assets/images/0bf20f0c235d570ad8983f8245f5c1c5-removebg-preview.png')),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                ),
                child: Image(
                  image: AssetImage('assets/images/mouse.png'),
                  // height: 1200,
                  // width: 1200,
                ),
              ),
              Text(
                'G502 HERO',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 35),
              ),
              Text(
                'HIGH PERFORMANCE',
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
              Text(
                'GAMING MOUSE',
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      child: Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 30,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.blue,
                      ),
                      height: 80,
                      width: 80,
                    ),
                  ),
                ),
              )
            ]),
          ),
        ));
  }
}
