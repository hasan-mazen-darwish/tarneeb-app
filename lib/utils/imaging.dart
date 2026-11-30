import 'dart:typed_data';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';

Future<XFile?> getGalleryImage() async {
  final picker = ImagePicker();
  final image = await picker.pickImage(source: ImageSource.gallery);
  return image;
}

Future<XFile?> getCameraImage() async {
  final picker = ImagePicker();
  final image = await picker.pickImage(source: ImageSource.camera);
  return image;
}

Future<Uint8List> compressImage(XFile image) async {
  return FlutterImageCompress.compressWithFile(
    image.path,
    minWidth: 1080,
    minHeight: 1080,
    quality: 70,
    format: CompressFormat.jpeg,
  ).then((v) => v!);
}
