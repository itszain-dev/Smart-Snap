import 'dart:io';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';

class ImageLabelService {
  final ImageLabeler _imageLabeler = ImageLabeler(options: ImageLabelerOptions());

  Future<List<ImageLabel>> processImage(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final labels = await _imageLabeler.processImage(inputImage);
    _imageLabeler.close();
    return labels;
  }
}
