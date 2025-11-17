import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class desighn2 extends StatefulWidget {
  const desighn2({super.key});

  @override
  State<desighn2> createState() => _desighn2State();
}

class _desighn2State extends State<desighn2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 800,
          width: 800,
          color: Colors.red,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
                child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 8, color: Colors.black),
                      borderRadius: BorderRadius.circular(30),
                      color: Color.fromARGB(255, 48, 178, 189),
                    ),
                    height: 600,
                    width: 320,
                    // child: Padding(
                    //   padding: const EdgeInsets.all(5),
                    //   child: Center(
                    //       child: Container(
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(30),
                    //       color: const Color.fromARGB(255, 39, 21, 21),
                    //     ),
                    //     height: 590,
                    //     width: 310,
                    // child: Row(children: [
                    //   Column(
                    //     children: [
                    //       Padding(
                    //         padding: const EdgeInsets.all(8.0),
                    //         child: Text(
                    //           '10:10 AM',
                    //           style: TextStyle(
                    //               fontFamily: 'font5',
                    //               fontSize: 13,
                    //               fontWeight: FontWeight.bold,
                    //               color: Colors.white),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    //   SizedBox(
                    //     width: 25,
                    //   ),
                    //   Column(
                    //     children: [
                    //       Padding(
                    //         padding: const EdgeInsets.all(5),
                    //         child: Container(
                    //           decoration: BoxDecoration(
                    //             borderRadius: BorderRadius.circular(50),
                    //             color: Colors.black,
                    //           ),
                    //           height: 30,
                    //           width: 100,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    //   SizedBox(
                    //     width: 10,
                    //   ),
                    //   Column(
                    //     children: [
                    //       Padding(
                    //         padding: const EdgeInsets.all(3.0),
                    //         child: Image(
                    //             height: 40,
                    //             width: 70,
                    //             image: AssetImage(
                    //                 'assets/images/bar-removebg-preview.png')),
                    //       ),

                    //     ],
                    //   ),
                    // ]),
                    child: Stack(
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                '9:30 AM',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: 'font5',
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            Container(
                              height: 30,
                              width: 150,
                              decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(20),
                                      bottomLeft: Radius.circular(20))),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Icon(
                              CupertinoIcons.wifi,
                              size: 15,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Icon(
                              CupertinoIcons.antenna_radiowaves_left_right,
                              size: 15,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Icon(
                              CupertinoIcons.battery_25_percent,
                              size: 18,
                            ),
                          ],
                        ),
                        Positioned(
                          top: 280,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 50),
                            child: Container(
                              height: 170,
                              width: 310,
                              decoration: BoxDecoration(
                                  color: Colors.amber,
                                  borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(40))),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 18),
                                    child: Text(
                                      'wednestday 5.30 pm',
                                      style: TextStyle(
                                          fontFamily: 'font6',
                                          color: Colors.black,
                                          fontWeight: FontWeight.w100),
                                    ),
                                  ),
                                  Text(
                                    'Adobe XD live event in Europe',
                                    style: TextStyle(
                                        fontFamily: 'font2',
                                        fontWeight: FontWeight.bold,
                                        fontSize: (20)),
                                  ),
                                  Row(
                                    children: [
                                      Stack(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 40.0),
                                            child: Container(
                                              height: 30,
                                              width: 30,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  color: Colors.white),
                                            ),
                                          ),
                                          Positioned(
                                            left: 25,
                                            child: Container(
                                              height: 30,
                                              width: 30,
                                              decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                      image: AssetImage(
                                                          'assets/images/images (1).jpg'),
                                                      fit: BoxFit.cover),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  color: Colors.black),
                                            ),
                                          ),
                                          Positioned(
                                            left: 80,
                                            child: Container(
                                                height: 30,
                                                width: 30,
                                                decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                      image: AssetImage(
                                                          'assets/images/mid.jpg'),
                                                      fit: BoxFit.cover),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  color: Colors.black,
                                                )),
                                          )
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                        Positioned(
                          top: 200,
                          child: Container(
                            height: 170,
                            width: 310,
                            decoration: BoxDecoration(
                                color: Colors.purple,
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(40))),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 18),
                                  child: Text(
                                    'Tuestday 5.30 pm',
                                    style: TextStyle(
                                        fontFamily: 'font6',
                                        color: Colors.black,
                                        fontWeight: FontWeight.w100),
                                  ),
                                ),
                                Text(
                                  'Practice French English And Spanish',
                                  style: TextStyle(
                                      fontFamily: 'font2',
                                      fontWeight: FontWeight.bold,
                                      fontSize: (20)),
                                ),
                                Row(
                                  children: [
                                    Stack(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 40.0),
                                          child: Container(
                                            height: 30,
                                            width: 30,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                                color: Colors.white),
                                          ),
                                        ),
                                        Positioned(
                                          left: 25,
                                          child: Container(
                                            height: 30,
                                            width: 30,
                                            decoration: BoxDecoration(
                                                image: DecorationImage(
                                                    image: AssetImage(
                                                        'assets/images/images (1).jpg'),
                                                    fit: BoxFit.cover),
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                                color: Colors.black),
                                          ),
                                        ),
                                        Positioned(
                                          left: 80,
                                          child: Container(
                                              height: 30,
                                              width: 30,
                                              decoration: BoxDecoration(
                                                image: DecorationImage(
                                                    image: AssetImage(
                                                        'assets/images/mid.jpg'),
                                                    fit: BoxFit.cover),
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                                color: Colors.black,
                                              )),
                                        )
                                      ],
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Positioned(
                          top: 90,
                          child: Container(
                            height: 150,
                            width: 310,
                            decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(40))),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 18.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: 45),
                                    child: Text('Today 5.30pm',
                                        style: TextStyle(
                                            fontFamily: 'font6',
                                            color: Colors.black,
                                            fontWeight: FontWeight.w100)),
                                  ),
                                  Text(
                                    'Yoga And Meditation For Beginers',
                                    style: TextStyle(
                                        fontFamily: 'font2',
                                        fontWeight: FontWeight.bold,
                                        fontSize: (20)),
                                  ),
                                  Row(
                                    children: [
                                      Stack(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 40.0),
                                            child: Container(
                                              height: 30,
                                              width: 30,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  color: Colors.white),
                                            ),
                                          ),
                                          Positioned(
                                            left: 25,
                                            child: Container(
                                              height: 30,
                                              width: 30,
                                              decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                      image: AssetImage(
                                                          'assets/images/images (1).jpg'),
                                                      fit: BoxFit.cover),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  color: Colors.black),
                                            ),
                                          ),
                                          Positioned(
                                            left: 80,
                                            child: Container(
                                                height: 30,
                                                width: 30,
                                                decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                      image: AssetImage(
                                                          'assets/images/images.jpg'),
                                                      fit: BoxFit.cover),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  color: Colors.black,
                                                )),
                                          )
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 30,
                          child: Container(
                            height: 100,
                            width: 310,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(40))),
                            child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  'assets/images/WhatsApp Image 2025-08-18 at 01.35.54_537aa34f.jpg'),
                                              fit: BoxFit.cover),
                                          color: Colors.black,
                                        ),
                                        height: 50,
                                        width: 50,
                                      ),
                                      Text(
                                        'You',
                                        style: TextStyle(fontFamily: 'font6'),
                                      )
                                    ],
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                              image: AssetImage('assetName')),
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          border: Border.all(
                                              color: Colors.pink, width: 2),
                                          color: Colors.white,
                                        ),
                                        height: 50,
                                        width: 50,
                                        child: Center(
                                          child: Icon(Icons.favorite_border),
                                        ),
                                      ),
                                      Text(
                                        'Health',
                                        style: TextStyle(fontFamily: 'font6'),
                                      )
                                    ],
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          border: Border.all(
                                              color: Colors.pink, width: 0.5),
                                        ),
                                        height: 50,
                                        width: 50,
                                        child: Center(
                                          child: Icon(Icons.trending_up),
                                        ),
                                      ),
                                      Text(
                                        'Treanding',
                                        style: TextStyle(fontFamily: 'font6'),
                                      )
                                    ],
                                  ),
                                ]),
                          ),
                        ),
                        Positioned(
                          bottom: 20,
                          right: 10,
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(50)),
                            child: Center(
                              child: Icon(Icons.add),
                            ),
                          ),
                        )
                      ],
                    ))),
          ),
        ),
      ),
    );

    ;
  }
}
