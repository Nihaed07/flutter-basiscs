import 'package:flutter/material.dart';

class DrawerEx extends StatefulWidget {
  const DrawerEx({super.key});

  @override
  State<DrawerEx> createState() => _DrawerExState();
}

class _DrawerExState extends State<DrawerEx> {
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
        color: const Color.fromARGB(255, 69, 100, 131),
      ),
    },
    {
      "name": "Bekham",
      "mwssage": "missed a video acll",
      "icons": Icons.missed_video_call,
      "time": "9:30",
      "avatar": "assets/images/5fdb0620-0652-4ada-8307-26f555aa6e73.jpeg",
      "status": CircleAvatar(
        backgroundColor: const Color.fromARGB(255, 69, 100, 131),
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
        backgroundColor: const Color.fromARGB(255, 69, 100, 131),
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
        backgroundColor: const Color.fromARGB(255, 69, 100, 131),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(floatingActionButton: Icon(Icons.edit,color: Colors.white,),
      backgroundColor: const Color(0xFF0E1621),

      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: Icon(Icons.dehaze, color: Colors.white),
            );
          },
        ),

        backgroundColor: const Color(0xFF17212B),

        title: Text(
          'Telegram',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
      ),
      drawerEnableOpenDragGesture: true,
      drawerEdgeDragWidth: double.infinity,
      drawerScrimColor: const Color.fromARGB(194, 0, 0, 0),
      drawer: Drawer(
        backgroundColor: const Color(0xFF17212B),
        width: 300,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: InkWell(
                onTap: () {},
                child: CircleAvatar(
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person, size: 72, color: Colors.white),
                ),
              ),
              decoration: BoxDecoration(color: const Color(0xFF0E1621)),
              accountName: Text('User'),
              accountEmail: Text('user123@gmail.com'),
            ),
            ListTile(
              leading: Icon(Icons.person, color: Colors.white),
              title: Text('Profile', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.group, color: Colors.white),
              title: Text('New groups', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.wallet, color: Colors.white),
              title: Text('Wallet', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.bookmark, color: Colors.white),
              title: Text(
                'Saved messages',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.call, color: Colors.white),
              title: Text('Calls', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.campaign, color: Colors.white),
              title: Text('New channel', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings_outlined, color: Colors.white),
              title: Text('Settings', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(chats[index]["avatar"]),
            ),
            title: Text(
              chats[index]['name'],
              style: TextStyle(color: Colors.white),
            ),
            subtitle: Row(
              children: [
                Icon(
                  chats[index]['icons'],
                  color: chats[index]['icons'] == Icons.done_all
                      ? Colors.blue
                      : chats[index]['icons'] == Icons.call_missed ||
                            chats[index]['icons'] == Icons.missed_video_call
                      ? Colors.red
                      : Colors.grey,
                ),
                SizedBox(width: 4),
                Text(
                  chats[index]['mwssage'],
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  chats[index]["time"],
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color.fromARGB(255, 250, 250, 250),
                  ),
                ),
                chats[index]["status"],
              ],
            ),
          );
        },
      ),
    );
  }
}
