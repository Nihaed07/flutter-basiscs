// import 'package:demo/trip/bottommnav.dart';
// import 'package:demo/trip/settings.dart';
import 'package:demo/telegram/trip/bottommnav.dart';
import 'package:demo/tudo/formdtls.dart';
import 'package:demo/whatsapp/bottomnav.dart';
import 'package:flutter/material.dart';

class Catagory extends StatefulWidget {
  const Catagory({super.key});

  @override
  State<Catagory> createState() => _CatagoryState();
}

class _CatagoryState extends State<Catagory> {
  final nameController = TextEditingController();

  String? age;

  final List<String> ageList = List.generate(100, (index) => '${index + 1}');

  String? grpVal;

  bool terms = false;

  List<String> genderList = ['Solo', 'Family', 'Couples'];

  List<Map<String, dynamic>> langList = [
    {'package': '1- time a day', 'value': false},
    {'package': '2-time a day', 'value': false},
    {'package': '3-time a day', 'value': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Example')),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      label: Text('Package'),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(age ?? 'NO OF Days'),
                        DropdownButton<String>(
                          items: ageList.map((value) {
                            return DropdownMenuItem(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (val) {
                            setState(() {
                              age = val;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),
                  Align(
                    alignment: AlignmentDirectional.bottomStart,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text(
                        'Type',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Column(
                    children: List.generate(genderList.length, (index) {
                      return RadioListTile(
                        value: genderList[index],
                        groupValue: grpVal,
                        onChanged: (val) {
                          setState(() {
                            grpVal = val;
                            print('grpVal $grpVal');
                          });
                        },
                        title: Text(genderList[index]),
                      );
                    }),
                  ),
                  SizedBox(height: 30),
                  Align(
                    alignment: AlignmentDirectional.bottomStart,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text(
                        'Food',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Column(
                    children: List.generate(langList.length, (index) {
                      return CheckboxListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 40),
                        value: langList[index]["value"],
                        onChanged: (val) {
                          setState(() {
                            langList[index]["value"] = val!;
                          });
                        },
                        title: Text(langList[index]["package"]),
                      );
                    }),
                  ),

                  SizedBox(height: 20),
                  MaterialButton(
                    color: Colors.black,
                    textColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    onPressed: () {
                      if (terms) {
                        if (grpVal != null &&
                            age != null &&
                            langList.map((e) => e['value']).isNotEmpty) {
                          print('Form Submitted');
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Formdtls(
                                name: nameController.text,
                                age: age!,
                                gender: grpVal!,
                                languages: langList
                                    .where((data) => data['value'] == true)
                                    .map<String>((e) => e['name'])
                                    .toList(),
                              ),
                            ),
                          );
                        } else {
                          print('Please fill all the fields');
                        }
                      }
                    },

                    child: InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Bottomnav()),
                      ),

                      child: Text('Submit'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
