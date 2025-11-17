import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageProviderEx extends ChangeNotifier {
  XFile? image;

  void pickImage(ImageSource source) async {
    final picker = await ImagePicker().pickImage(source: source);
    if (picker != null) {
      image = XFile(picker.path);
      notifyListeners(); // update the changes of the items in screen like setstate
    }
  }       
}
