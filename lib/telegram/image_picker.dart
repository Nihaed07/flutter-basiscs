import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class image_picker extends StatefulWidget {
  const image_picker({super.key});

  @override
  State<image_picker> createState() => _image_pickerState();
}

class _image_pickerState extends State<image_picker> {
  XFile? image;

  void filePicker() async {}

  void pickerImage(ImageSource src) async {
    final getImage = await ImagePicker().pickImage(source: src);

    if (getImage != null) {
      setState(() {
        image = getImage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(
          child: Text(
            'Image Picker',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Center(
        child: Stack(
          children: [
            GestureDetector(
              onTap: () {
                if (image != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FullScreenView(image: image),
                    ),
                  );
                }
              },
              child: Hero(
                tag: 'profile',
                child: CircleAvatar(
                  // child: Icon(
                  //   Icons.person,
                  //   size: 200,
                  //   color: Colors.blueGrey,
                  // ),
                  radius: 100,
                  backgroundImage: image == null
                      ? null
                      : FileImage(File(image!.path)),
                  backgroundColor: const Color.fromARGB(255, 97, 88, 88),
                ),
              ),
            ),
            Positioned(
              right: 20,
              bottom: 20,
              child: InkWell(
                onTap: () {
                  // pickerImage();
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                      ),
                      contentPadding: EdgeInsets.all(5),
                      titlePadding: EdgeInsets.all(10),

                      title: Text("select option"),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            onTap: () {
                              pickerImage(ImageSource.camera);
                              Navigator.pop(context);
                            },
                            title: Text("Camera"),
                            leading: Icon(Icons.camera_alt_outlined),
                          ),
                          ListTile(
                            onTap: () {
                              pickerImage(ImageSource.gallery);
                              Navigator.pop(context);
                            },
                            title: Text("Gallery"),
                            leading: Icon(Icons.photo),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                child: CircleAvatar(
                  radius: 25,
                  child: Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.blueGrey,
                  ),
                  backgroundColor: Colors.grey[300],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FullScreenView extends StatefulWidget {
  XFile? image;
  FullScreenView({super.key, required this.image});

  @override
  State<FullScreenView> createState() => _FullScreenViewState();
}

class _FullScreenViewState extends State<FullScreenView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        title: Text('Profile photo'),
      ),
      backgroundColor: Colors.transparent,
      body: Center(
        child: Hero(
          tag: 'profile',
          child: InteractiveViewer(
            child: Image(image: FileImage(File(widget.image!.path))),
          ),
        ),
      ),
    );
  }
}
