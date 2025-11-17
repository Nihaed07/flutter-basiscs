import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String value = '0'; // First operand
  String secondValue = ''; // Second operand
  String operator = ''; // Current operator (+, -, *, /)
  String displayedValue = '0'; // What the user currently sees
  bool isResultCalculated = false;

    void clearAll() {
    setState(() {
      value = '0';
      secondValue = '';
      operator = '';
      displayedValue = '0';
      isResultCalculated = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Center(
          child: Text(
            'Calculator',
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 30,
                fontFamily: 'font3'),
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 30),
              height: 150,
              color: Colors.black,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // children: [
                    //   Padding(
                    //     padding: const EdgeInsets.only(left: 10, top: 10),
                    //     child: InkWell(
                    //       onTap: () {},
                    //       child: Icon(
                    //         Icons.history,
                    //         color: Colors.grey[600],
                    //       ),
                    //     ),
                    //   ),
                    //   Padding(
                    //     padding: const EdgeInsets.only(right: 10, top: 10),
                    //     child: InkWell(
                    //       onTap: () {},
                    //       child: Icon(
                    //         Icons.more_vert,
                    //         color: Colors.grey[600],
                    //       ),
                    //     ),
                    //   ),
                    // ],
                  ),
                  Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20, top: 35),
                        child: Text(
                          "${value+secondValue}",
                          style: TextStyle(color: Colors.white, fontSize: 80),
                        ),
                      ))
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        clearAll();
                      });
                    },
                    child: Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: const Color.fromARGB(255, 233, 87, 76),
                      ),
                      child: Center(
                          child: Text(
                        'AC',
                        style: TextStyle(fontSize: 50, fontFamily: 'font3'),
                      )),
                    ),
                  ),
                  SizedBox(
                    width: 40,
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {});
                    },
                    child: Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          color: Colors.grey[600]),
                      child: Center(
                          child: Text(
                        '÷',
                        style: TextStyle(fontSize: 50),
                      )),
                    ),
                  ),
                  SizedBox(
                    width: 40,
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        // value = (value * 10) / 100;
                      });
                    },
                    child: Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          color: Colors.grey[600]),
                      child: Center(
                          child: Text(
                        '%',
                        style: TextStyle(fontSize: 50),
                      )),
                    ),
                  ),
                  SizedBox(
                    width: 40,
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: const Color.fromARGB(255, 233, 87, 76),
                      ),
                      child: Center(child: Icon(Icons.backspace)),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      if(value.contains('+') || value.contains('-') || value.contains('*')|| value.contains('/')){
                      secondValue += "7";
                     }else{
                      value += "7";
                     }
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '7',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      value += '8';
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '8',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      value += '9';
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '9',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {});
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Colors.grey[600]),
                    child: Center(
                        child: Text(
                      'x',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      value += "4";
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '4',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      value += "5";
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '5',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      value += "6";
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '6',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {},
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Colors.grey[600]),
                    child: Center(
                        child: Text(
                      '-',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      value += "1";
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '1',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      value += "2";
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '2',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      value += "3";
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.blueGrey,
                    ),
                    child: Center(
                        child: Text(
                      '3',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      value += "+";
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Colors.grey[600],
                    ),
                    child: Center(
                        child: Text(
                      '+\n',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {

                     if(value.contains('+') || value.contains('-') || value.contains('*')|| value.contains('/')){
                      secondValue += "0";
                     }else{
                      value += "0";
                     }


                      
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: const Color.fromARGB(255, 233, 87, 76),
                    ),
                    child: Center(
                        child: Text(
                      '0',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {});
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Colors.grey[600]),
                    child: Center(
                        child: Text(
                      '.',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
                SizedBox(
                  width: 1,
                ),
                // Container(
                //     height: 80,
                //     width: 80,
                //     decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(40),
                //       color: Colors.grey[600],
                //     ),
                //     child: Icon(Icons.backspace)),
                SizedBox(
                  width: 40,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                     value;
                    });
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: const Color.fromARGB(255, 233, 87, 76),
                    ),
                    child: Center(
                        child: Text(
                      '=',
                      style: TextStyle(fontSize: 50),
                    )),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
