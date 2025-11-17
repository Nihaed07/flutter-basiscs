import 'package:demo/telegram/image_picker.dart';
import 'package:demo/telegram/trip/Expense.dart';
import 'package:demo/telegram/trip/catagory.dart';
import 'package:demo/telegram/trip/notification.dart';
import 'package:demo/tudo/formpass.dart';
import 'package:demo/tudo/tudoo.dart';
import 'package:demo/whatsapp/chats.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  List<Map<String, dynamic>> setting = [
    {
      "text": "Profile",
      "icon": Icons.person,
      "page": image_picker(),
      // "image": "assets/images/Taj Mahal, Agra, Uttar Pradesh, India.jpg",
    },

    {
      "text": "Language",
      "icon": Icons.language,
      "page": Expense(),

      // "image": "assets/images/Taj Mahal, Agra, Uttar Pradesh, India.jpg",
    },
    {
      "text": "Notificatons",
      "icon": Icons.notifications,
      "page": Notification1(),

      // "image": "assets/images/Taj Mahal, Agra, Uttar Pradesh, India.jpg",
    },
    {
      "text": "Add catagory",
      "icon": Icons.add_box_outlined,
      "page": Catagory(),

      // "image": "assets/images/Taj Mahal, Agra, Uttar Pradesh, India.jpg",
    },
  ];
  int? selectIndex;
  bool agree = false;
  String? type;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Center(
          child: Text(
            'Settings',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ),
      ),
      body: Center(
        child: InkWell(
          onTap: () {},
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 60),
                child: Container(
                  width: 450,
                  margin: EdgeInsets.all(10),
                  child: GridView.builder(
                    itemCount: setting.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final item = setting[index];
                      return GestureDetector(
                        onTap: () {
                          if (index == 1) {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(children: [Text('Language')]),
                                      DropdownButton(
                                        value: type,
                                        items: [
                                          DropdownMenuItem(
                                            child: Text('Malayalam'),
                                            value: 'Malayalam',
                                          ),
                                          DropdownMenuItem(
                                            child: Text('English'),
                                            value: 'English',
                                          ),
                                          DropdownMenuItem(
                                            child: Text('Hindi'),
                                            value: 'Hindi',
                                          ),
                                          DropdownMenuItem(
                                            child: Text('Kannada'),
                                            value: 'Kannada',
                                          ),
                                          DropdownMenuItem(
                                            child: Text('Tamil'),
                                            value: 'Tamil',
                                          ),
                                          DropdownMenuItem(
                                            child: Text('Telungu'),
                                            value: 'Telungu',
                                          ),
                                        ],

                                        onChanged: (value) {
                                          (() {
                                            type = value!;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text('Select'),
                                    ),
                                  ],

                                  title: Text('Select Language'),
                                );
                              },
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => setting[index]["page"],
                              ),
                            );
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.blueAccent,
                            // image: DecorationImage(
                            //   image: AssetImage(item['image']),
                            //   fit: BoxFit.cover,
                            // ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                item['icon'],
                                size: 100,
                                color: Colors.white,
                              ),
                              SizedBox(height: 10),
                              Text(
                                item['text'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Checkbox(
                      value: agree,
                      onChanged: (val) {
                        setState(() {
                          agree = val!;
                        });
                      },
                    ),
                  ),
                  Icon(Icons.notifications, color: Colors.blueAccent),
                  Text(
                    'Enable Notification',
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
