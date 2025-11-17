import 'package:flutter/material.dart';

class Percentage extends StatefulWidget {
  const Percentage({super.key});

  @override
  State<Percentage> createState() => _PercentageState();
}

class _PercentageState extends State<Percentage> {
  int? AP;
  int? A;
  int? BP;
  int? B;
  int? CP;
  int? C;
  int? D;
  int? DP;
  int? E;
  final List<int> mark = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  double percentage = 0;
  void calper() {
    double? Sumby = 1.11;

    int TGP = ((AP ?? 0) * 9) +
        ((A ?? 0) * 8) +
        ((BP ?? 0) * 7) +
        ((B ?? 0) * 6) +
        ((CP ?? 0) * 5) +
        ((C ?? 0) * 4) +
        ((DP ?? 0) * 3) +
        ((D ?? 0) * 2);
    // ((D ?? 0) * 0);
    setState(() {
      percentage = Sumby * TGP;
    });
  }

  int get totalSelected {
    return (AP ?? 0) +
        (A ?? 0) +
        (BP ?? 0) +
        (B ?? 0) +
        (CP ?? 0) +
        (C ?? 0) +
        (DP ?? 0) +
        (D ?? 0);
    // (E ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(192, 251, 106, 154),
        title: Center(
          child: Text(
            'SSLC MARK',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(
                    'assets/images/download (3)-Picsart-AiImageEnhancer.jpg'),
                fit: BoxFit.cover)),
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 200),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildDropdownInt(
                        label: "A+",
                        value: AP,
                        items: mark,
                        onChanged: (val) {
                          setState(() {
                            mark.removeAt(val!);
                          });

                          setState(() {
                            AP = val;
                          });
                        },
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: _buildDropdownInt(
                        label: "A",
                        value: A,
                        items: mark,
                        onChanged: (val) {
                          setState(
                            () {
                              A = val;
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownInt(
                      label: "B+",
                      value: BP,
                      items: mark,
                      onChanged: (val) {
                        setState(() {
                          BP = val;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: _buildDropdownInt(
                      label: "B",
                      value: B,
                      items: mark,
                      onChanged: (val) {
                        setState(
                          () {
                            B = val;
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownInt(
                      label: "C+",
                      value: CP,
                      items: mark,
                      onChanged: (val) {
                        setState(() {
                          CP = val;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: _buildDropdownInt(
                      label: "C",
                      value: C,
                      items: mark,
                      onChanged: (val) {
                        setState(
                          () {
                            C = val;
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownInt(
                      label: "D+",
                      value: DP,
                      items: mark,
                      onChanged: (val) {
                        setState(() {
                          DP = val;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: _buildDropdownInt(
                      label: "D",
                      value: D,
                      items: mark,
                      onChanged: (val) {
                        setState(
                          () {
                            D = val;
                          },
                        );
                      },
                    ),
                    
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Your Percentage = ",
                    style: TextStyle(
                        color: Colors.red,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "$percentage%",
                    style: TextStyle(
                        color: Colors.green,
                        fontFamily: 'dcards',
                        fontWeight: FontWeight.bold,
                        fontSize: 25),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              // SizedBox(
              //   height: 10,
              // ),
              SizedBox(
                height: 30,
              ),
              InkWell(
                onTap: () {
                  calper();
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 50),
                  child: Container(
                    width: 200,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(30),
                      ),
                      color: Colors.white,
                    ),
                    child: Center(
                        child: Text(
                      "percentage",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.red),
                    )),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownInt({
    required String label,
    required int? value,
    required List<int> items,
    required Function(int?) onChanged,
  }) {
    return DropdownButtonFormField<int>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(0),
            bottomLeft: Radius.circular(0),
          ),
        ),
      ),
      items: items
          .map((item) => DropdownMenuItem(
                value: item,
                child:
                    Text(item.toString()), // convert int to string for display
              ))
          .toList(),
      onChanged: onChanged,
    );
  }
}
