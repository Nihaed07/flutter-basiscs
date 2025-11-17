import 'package:flutter/material.dart';

class cards extends StatefulWidget {
  const cards({super.key});

  @override
  State<cards> createState() => _cardsState();
}

class _cardsState extends State<cards> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 600,
          width: 500,
          color: Colors.white,
          child: Stack(alignment: Alignment.center, children: [
            Positioned(
              top: 0,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.purple,
                ),
                height: 200,
                width: 320,
              ),
            ),
            Positioned(
              top: 20,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: const Color.fromARGB(255, 12, 78, 192),
                ),
                height: 200,
                width: 340,
              ),
            ),
            Positioned(
              top: 40,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.black,
                ),
                height: 200,
                width: 360,
              ),
            ),
            Positioned(
              top: 60,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.grey,
                ),
                height: 200,
                width: 380,
              ),
            ),
            Positioned(
              top: 80,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(colors: [
                      Color.fromARGB(255, 16, 18, 72),
                       Color.fromARGB(255, 61, 64, 162),
                  ]),
                   color: Color.fromARGB(255, 16, 18, 72),
                ),
                height: 250,
                width: 400,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'STATE BANK OF INDIA',
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(
                                width: 120,
                              ),
                              Image(
                                  height: 50,
                                  width: 80,
                                  image:
                                      AssetImage('assets/images/SBI-Logo.png')),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image(
                                  height: 50,
                                  width: 50,
                                  image: AssetImage('assets/images/chip.png'),
                                ),
                              ),
                              SizedBox(
                                width: 270,
                              ),
                              Image(
                                  height: 50,
                                  width: 50,
                                  image: AssetImage('assets/images/nfc.png')),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            '1245  7896  4123 7896 ',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'VALID \nFROM  ',
                                style:
                                    TextStyle(color: Colors.white, fontSize: 8),
                              ),
                              Text(
                                '10/26',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic),
                              ),
                              SizedBox(
                                width: 80,
                              ),
                              Text(
                                'EXP\nDATE',
                                style:
                                    TextStyle(color: Colors.white, fontSize: 8),
                              ),
                              Text(
                                '10/30',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic),
                              ),
                              SizedBox(
                                height: 33,
                              ),
                            ],
                          ),
                          Text(
                            'NIIHAD ALI V',
                            style: TextStyle(color: Colors.white),
                          )
                        ],
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Image(
                            width: 100,
                            height: 100,
                            image: AssetImage('assets/images/visa2.png')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
