import 'package:flutter/material.dart';

class ds extends StatefulWidget {
  const ds({super.key});

  @override
  State<ds> createState() => _dsState();
}

class _dsState extends State<ds> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Color.fromARGB(234, 6, 6, 6),
      body: Center(
          child: Container(
        height: 700,
        width: 600,
        color: Color.fromARGB(234, 6, 6, 6),
        child: Stack(children: [
          Center(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.black,
              ),
              height: 600,
              width: 320,
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Color.fromARGB(255, 22, 20, 20),
                  ),
                  child: Column(
                    
                    children: [
                      
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text('10:10 AM',
                                style: TextStyle(
                                    fontSize: 15,fontFamily: 'font6', color: Colors.white)),
                          ),
                          SizedBox(
                            width: 25,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors.black,
                                ),
                                height: 30,
                                width: 100,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 20,
                          ),
                          Image(
                              height: 38,
                              width: 65,
                              image: AssetImage(
                                'assets/images/bar-removebg-preview.png',
                              ))
                        ],
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Center(
                        child: Text(
                          'BMW',
                          style: TextStyle(
                              fontStyle: FontStyle.italic,
                              color: Colors.white,
                              fontSize: 30),
                        ),
                      ),
                      Text(
                        ' (Bayerishce Motoren Werke)',
                        style:
                            TextStyle(fontFamily: 'font5', color: Colors.white),
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                  image: DecorationImage(
                                      image:
                                          AssetImage('assets/images/left.jpg'),
                                      fit: BoxFit.cover)),
                              height: 280,
                              width: 68,
                            ),
                          ),
                          SizedBox(),
                          Align(
                            alignment: Alignment.center,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                  image: DecorationImage(
                                      image: AssetImage(
                                          'assets/images/WhatsApp Image 2025-08-18 at 01.35.54_537aa34f.jpg'),
                                      fit: BoxFit.cover)),
                              height: 300,
                              width: 135,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.1),
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                  image: DecorationImage(
                                      image:
                                          AssetImage('assets/images/right.jpg'),
                                      fit: BoxFit.cover)),
                              height: 280,
                              width: 68,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Center(
                        child: Text(
                          '      BMW is a GERMAN company \nwho produce cars and motorbikes. ',
                          style: TextStyle(
                              color: Colors.white, fontFamily: 'font23'),
                        ),
                      ),
                      SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 22, 20, 20),
                                  borderRadius: BorderRadius.circular(30)),
                              height: 10,
                              width: 10,
                            ),
                            SizedBox(
                              width: 120,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: const Color.fromARGB(142, 158, 158, 158),
                                  borderRadius: BorderRadius.circular(30)),
                              height: 10,
                              width: 10,
                            ),
                            SizedBox(
                              width: 2,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 158, 158, 158),
                                  borderRadius: BorderRadius.circular(30)),
                              height: 10,
                              width: 10,
                            ),
                            SizedBox(
                              width: 2,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: Color.fromARGB(111, 158, 158, 158),
                                  borderRadius: BorderRadius.circular(30)),
                              height: 10,
                              width: 10,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 37,),
                      Container(
                        height: 2,
                        width: 100,
                        color: Colors.white,
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        ]),
      )),
    );
  }
}
