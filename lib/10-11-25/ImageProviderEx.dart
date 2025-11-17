import 'dart:io';

import 'package:demo/10-11-25/image_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ImagePEx extends StatelessWidget {
  const ImagePEx({super.key});

  @override
  Widget build(BuildContext context) {
    final image = Provider.of<ImageProviderEx>(context).image;

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: const Text(
            'Image Picker Example',
            style: TextStyle(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: image != null
            ? kIsWeb
                  ? Image.network(image.path, fit: BoxFit.cover)
                  : Image.file(File(image.path), fit: BoxFit.cover)
            : Center(child: Text('No image selected.')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<ImageProviderEx>(
            context,
            listen: false,
          ).pickImage(ImageSource.gallery);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
