import 'package:flutter/material.dart';

class chats extends StatefulWidget {
  const chats({super.key});

  @override
  State<chats> createState() => _chatsState();
}

class _chatsState extends State<chats> {
  List<String> text = [
    'All',
    'Unread',
    'Favourite',
    'Personal',
    'Groups',
    'Mentions',
    'Community',
    'Calls',
    '+',
  ];
  List<Map<String, dynamic>> chats = [
    {
      "name": "Mr.Bean",
      "mwssage": "image",
      "icons": Icons.image,
      "time": "10:05",
      "avatar":
          "assets/images/Mr_ Bean is a very puerile person, his actions are….jpeg",
      "status": Icon(
        Icons.push_pin,
        color: const Color.fromARGB(255, 79, 130, 76),
      ),
    },
    {
      "name": "Bekham",
      "mwssage": "missed a video acll",
      "icons": Icons.missed_video_call,
      "time": "9:30",
      "avatar": "assets/images/5fdb0620-0652-4ada-8307-26f555aa6e73.jpeg",
      "status": CircleAvatar(
        backgroundColor: Colors.green,
        child: Text(
          '2',
          style: TextStyle(
            fontSize: 10,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        radius: 8,
      ),
    },
    {
      "name": "Tom",
      "mwssage": "how are you?",
      "icons": Icons.done_all,
      "time": "9.00",
      "avatar":
          "assets/images/15 Best Tom Holland Haircut Ideas To Copy in 2023….jpeg",
      "status": SizedBox(),
    },
    {
      "name": "Smith",
      "mwssage": "hey",
      "icons": Icons.check,
      "time": "9:00",
      "avatar": "assets/images/a16c79c3-cf30-4ee4-860e-9c1156f6aedf.jpeg",
      "status": SizedBox(),
    },
    {
      "name": "Chaplin",
      "mwssage": "hello",
      "icons": Icons.check,
      "time": "8:45",
      "avatar": "assets/images/a78d5c80-9d45-4e7c-9b1b-95e907dae8e1.jpeg",
      "status": SizedBox(),
    },
    {
      "name": "alvares",
      "mwssage": "time?",
      "icons": Icons.done_all,
      "time": "8:40",
      "avatar": "assets/images/b3a951fb-a54e-4591-99a9-e193f70b4baa.jpeg",
      "status": SizedBox(),
    },
    {
      "name": "maldini",
      "mwssage": "place?",
      "icons": Icons.check,
      "time": "8:30",
      "avatar":
          "assets/images/Discover the mind-blowing world of AI-generated….jpeg",
      "status": SizedBox(),
    },
    {
      "name": "gerrad",
      "mwssage": "missed a call",
      "icons": Icons.call_missed,
      "time": "8:25",
      "avatar":
          "assets/images/fashion designer for 2025 The world of fashion is….jpeg",
      "status": SizedBox(),
    },
    {
      "name": "xabi",
      "mwssage": "image",
      "icons": Icons.image,
      "time": "8:15",
      "avatar":
          "assets/images/Happy millennial african american man in glasses….jpeg",
      "status": CircleAvatar(
        backgroundColor: Colors.green,
        child: Text(
          '2',
          style: TextStyle(
            fontSize: 10,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        radius: 8,
      ),
    },
    {
      "name": "assensio",
      "mwssage": "come fast",
      "icons": Icons.image,
      "time": "08:00",
      "avatar": "assets/images/Muriel Vilela.jpeg",
      "status": CircleAvatar(
        backgroundColor: Colors.green,
        child: Text(
          '5',
          style: TextStyle(
            fontSize: 10,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        radius: 8,
      ),
    },
    {
      "name": "ramos",
      "mwssage": "missed a call",
      "icons": Icons.call_missed,
      "time": "08:00",
      "avatar":
          "assets/images/vectors, photos and PSD files _ Free download.jpeg",
      "status": SizedBox(),
    },
  ];

  int? selectedinedx = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            'WhatsApp',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 16, 15),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.qr_code_scanner_outlined, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.photo_camera_outlined, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert_sharp, color: Colors.white),
          ),
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 0, 16, 15),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(208, 66, 66, 66),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: const Color.fromARGB(146, 255, 255, 255),
                  ),
                  labelText: 'Ask Meta AI or Search',
                  labelStyle: TextStyle(
                    color: const Color.fromARGB(146, 255, 255, 255),
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: text.length,
                itemBuilder: (BuildContext context, int index) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        selectedinedx = index;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.all(5),
                      width: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white),
                        borderRadius: BorderRadius.circular(30),
                        color: selectedinedx == index
                            ? const Color.fromARGB(255, 4, 43, 5)
                            : const Color.fromARGB(255, 0, 16, 15),
                      ),
                      child: Center(
                        child: Text(
                          text[index],
                          style: TextStyle(
                            color: selectedinedx == index
                                ? Colors.white
                                : const Color.fromARGB(146, 255, 255, 255),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(chat["avatar"]),
                    radius: 30,
                  ),
                  title: Text(
                    chat["name"],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 250, 250, 250),
                    ),
                  ),
                  subtitle: Row(
                    children: [
                      Icon(
                        chat['icons'],
                        color: chat['icons'] == Icons.done_all
                            ? Colors.blue
                            : chat['icons'] == Icons.call_missed ||
                                  chat['icons'] == Icons.missed_video_call
                            ? Colors.red
                            : Colors.grey,
                      ),
                      SizedBox(width: 4),
                      Text(
                        chat["mwssage"],
                        style: TextStyle(
                          color: const Color.fromARGB(255, 250, 250, 250),
                        ),
                      ),
                    ],
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        chat["time"],
                        style: TextStyle(
                          fontSize: 12,
                          color: const Color.fromARGB(255, 250, 250, 250),
                        ),
                      ),
                      chat["status"],
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
