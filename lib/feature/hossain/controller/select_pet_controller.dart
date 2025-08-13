import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class PetController extends GetxController {
  final pets = <File>[].obs;
  final _picker = ImagePicker();

  Future<void> addFromGallery() async {
    final XFile? x = await _picker.pickImage(source: ImageSource.gallery);
    if (x != null) pets.add(File(x.path));
  }

  void removeAt(int index) {
    if (index >= 0 && index < pets.length) pets.removeAt(index);
  }
}