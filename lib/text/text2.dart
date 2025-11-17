import 'package:flutter/material.dart';

class Txt extends StatefulWidget {
  const Txt({super.key});

  @override
  State<Txt> createState() => _TxtState();
}

class _TxtState extends State<Txt> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/download4.jpg'),
          fit: BoxFit.cover,
          filterQuality: FilterQuality.high,
        ),
        color: Colors.white,
      ),
      child: Container(
        decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4))]),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.arrow_back,
                    size: 35,
                    color: Color.fromARGB(196, 255, 255, 255),
                  ),
                ],
              ),
              SizedBox(height: 200),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '5/6',
                        style: TextStyle(
                            color: Color.fromARGB(196, 255, 255, 255)),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Color.fromARGB(196, 255, 255, 255)),
                            height: 8,
                            width: 150,
                          ),
                          Icon(Icons.arrow_circle_right_outlined,
                              size: 50,
                              color: Color.fromARGB(196, 255, 255, 255)),
                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Type 05',
                          style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(196, 255, 255, 255)),
                        ),
                      ),
                      Text(
                        'The bougainvillea plant is a thorny vine that can reach anywhere from 3 to 39 feet in height. In areas that lie closer to the equator, bougainvilleas bloom all year long, but in non-tropical locations, their bloom cycles last only four to six weeks',
                        style: TextStyle(
                            fontFamily: "font6",
                            color: Color.fromARGB(196, 255, 255, 255)),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 150,
                            width: 120,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/download (5).jpg'),
                                  fit: BoxFit.cover),
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                            ),
                          ),
                          Container(
                            height: 150,
                            width: 120,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/download (6).jpg'),
                                  fit: BoxFit.cover),
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                            ),
                          ),
                          Container(
                            height: 150,
                            width: 120,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/download (7).jpg'),
                                  fit: BoxFit.cover),
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      height: double.infinity,
      width: double.infinity,
    ));
  }
}
