import 'package:demo/tudo/formdtls.dart';
import 'package:flutter/material.dart';
// import 'package:new_app/pass_data_nextpage/form_details.dart';
// import 'package:new_idea/drawer_ex.dart';
// import 'package:new_idea/pass_data/form_details.dart';

class FormEx extends StatefulWidget {
  const FormEx({super.key});

  @override
  State<FormEx> createState() => _FormExState();
}

class _FormExState extends State<FormEx> {
  final nameController = TextEditingController();

  String? age;

  final List<String> ageList = List.generate(100, (index) => '${index + 1}');

  String? grpVal;

  // List<bool> langList = [false, false, false];

  bool terms = false;

  List<String> genderList = ['Male', 'Female', 'Others'];

  List<Map<String, dynamic>> langList = [
    {'name': 'English', 'value': false},
    {'name': 'Hindi', 'value': false},
    {'name': 'Malayalam', 'value': false},
    {'name': 'Tamil', 'value': false},
    {'name': 'Gujarati', 'value': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Form Example'),
        ),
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
                          label: Text('Name'),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30))),
                    ),
                    SizedBox(
                      height: 30,
                    ),

                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(30)),
                        width: double.infinity,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(age ?? 'Age'),
                            DropdownButton<String>(
                              // items: [
                              //   DropdownMenuItem(child: Text('1'), value: '1'),
                              //   DropdownMenuItem(child: Text('2'), value: '2'),
                              //   DropdownMenuItem(child: Text('3'), value: '3'),
                              //   DropdownMenuItem(child: Text('4'), value: '4'),
                              //   DropdownMenuItem(child: Text('5'), value: '5'),
                              //   DropdownMenuItem(child: Text('6'), value: '6'),
                              //   DropdownMenuItem(child: Text('7'), value: '7'),
                              //   DropdownMenuItem(child: Text('8'), value: '8'),
                              //   DropdownMenuItem(child: Text('9'), value: '9'),
                              // ],
                              items: ageList.map((value) {
                                return DropdownMenuItem(
                                    value: value, child: Text(value));
                              }).toList(),
                              onChanged: (val) {
                                setState(() {
                                  age = val;
                                });
                              },
                            ),
                          ],
                        )),
                    // TextFormField(
                    //   readOnly: true,
                    //   decoration: InputDecoration(
                    //       label: Text('Age'),
                    //       suffixIcon: IconButton(
                    //           onPressed: () {
                    //             Builder(builder: (context) {
                    //               return DropdownButton<String>(
                    //                 items: List.generate(
                    //                         100, (index) => '${index + 1}')
                    //                     .map((String value) {
                    //                   return DropdownMenuItem<String>(
                    //                     value: value,
                    //                     child: Text(value),
                    //                   );
                    //                 }).toList(),
                    //                 onChanged: (val) {},
                    //               );
                    //             });
                    //           },
                    //           icon: Icon(Icons.arrow_drop_down)),
                    //       border: OutlineInputBorder(
                    //           borderRadius: BorderRadius.circular(30))),
                    // ),
                    SizedBox(height: 30),
                    Align(
                      alignment: AlignmentDirectional.bottomStart,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          'Gender',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    // RadioButtons / RadioListTile

                    // RadioListTile(
                    //   value: 'Male',
                    //   groupValue: grpVal,
                    //   onChanged: (val) {
                    //     setState(() {
                    //       grpVal = val;
                    //       print('grpVal $grpVal');
                    //     });
                    //   },
                    //   title: Text('Male'),
                    // ),
                    // RadioListTile(
                    //   value: 'Female',
                    //   groupValue: grpVal,
                    //   onChanged: (val) {
                    //     setState(() {
                    //       grpVal = val;
                    //       print('grpVal $grpVal');
                    //     });
                    //   },
                    //   title: Text('Female'),
                    // ),
                    // RadioListTile(
                    //   value: 'Others',
                    //   groupValue: grpVal,
                    //   onChanged: (val) {
                    //     setState(() {
                    //       grpVal = val;
                    //       print('grpVal $grpVal');
                    //     });
                    //   },
                    //   title: Text('Others'),
                    // ),

                    //   OR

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
                    })),
                    SizedBox(height: 30),
                    Align(
                      alignment: AlignmentDirectional.bottomStart,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          'Languages',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    // CheckboxListTile(
                    //     contentPadding: EdgeInsets.symmetric(horizontal: 40),
                    //     value: langList[0],
                    //     onChanged: (val) {
                    //       setState(() {
                    //         langList[0] = val!;
                    //       });
                    //     },
                    //     title: Text('English')),
                    // CheckboxListTile(
                    //     contentPadding: EdgeInsets.symmetric(horizontal: 40),
                    //     value: langList[1],
                    //     onChanged: (val) {
                    //       setState(() {
                    //         langList[1] = val!;
                    //       });
                    //     },
                    //     title: Text('Hindi')),
                    // CheckboxListTile(
                    //     contentPadding: EdgeInsets.symmetric(horizontal: 40),
                    //     value: langList[2],
                    //     onChanged: (val) {
                    //       setState(() {
                    //         langList[2] = val!;
                    //       });
                    //     },
                    //     title: Text('Gujarati')),

                    //   OR

                    Column(
                        children: List.generate(
                      langList.length,
                      (index) {
                        return CheckboxListTile(
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 40),
                            value: langList[index]["value"],
                            onChanged: (val) {
                              setState(() {
                                langList[index]["value"] = val!;
                              });
                            },
                            title: Text(langList[index]["name"]));
                      },
                    )),  

                    Row(
                      children: [
                        Checkbox(
                            value: terms,
                            onChanged: (val) {
                              setState(() {
                                terms = val!;
                              });
                            }),
                        Text('I agree to the terms and conditions'),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    MaterialButton(
                        color: Colors.black,
                        textColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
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
                                                .where((data) =>
                                                    data['value'] == true)
                                                .map<String>((e) => e['name'])
                                                .toList(),
                                          )));
                            } else {
                              print('Please fill all the fields');
                            }
                          } else {
                            print('Please agree to the terms and conditions');
                          }
                        },
                        child: Text('Submit'))
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
