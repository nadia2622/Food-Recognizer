import 'dart:io';
import 'dart:isolate';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class MLService {
  Interpreter? _interpreter;
  List<String>? _labels;

  Future<void> loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('assets/vision-classifier-food-v1.tflite');
      await _loadLabels();
    } catch (e) {
      print("Error loading model: $e");
    }
  }

  Future<void> _loadLabels() async {
    final labelData = await rootBundle.loadString('assets/labels.txt');
    _labels = labelData.split('\n');
  }

  Future<Map<String, dynamic>?> classifyImage(String imagePath) async {
    if (_interpreter == null || _labels == null) return null;

    final result = await Isolate.run(() => _processAndRunInference(
      imagePath,
      _interpreter!.address,
      _labels!,
    ));

    return result;
  }

  static Future<Map<String, dynamic>?> _processAndRunInference(
      String imagePath, int interpreterAddress, List<String> labels) async {
    try {
      final image = await img.decodeImageFile(imagePath);
      if (image == null) return null;

      final resizedImage = img.copyResize(image, width: 224, height: 224);
      
      var input = List.generate(
          1,
          (i) => List.generate(
              224,
              (j) => List.generate(
                  224,
                  (k) => List.generate(3, (l) => 0))));

      for (int y = 0; y < 224; y++) {
        for (int x = 0; x < 224; x++) {
          final pixel = resizedImage.getPixel(x, y);
          // Model takes UINT8
          input[0][y][x][0] = pixel.r.toInt();
          input[0][y][x][1] = pixel.g.toInt();
          input[0][y][x][2] = pixel.b.toInt();
        }
      }

      final interpreter = Interpreter.fromAddress(interpreterAddress);
      
      var output = List.filled(1 * labels.length, 0).reshape([1, labels.length]);
      interpreter.run(input, output);
      
      final List<int> scores = (output[0] as List).cast<int>();
      
      int maxScoreIndex = 0;
      int maxScore = 0;
      for (int i = 0; i < scores.length; i++) {
        if (scores[i] > maxScore) {
          maxScore = scores[i];
          maxScoreIndex = i;
        }
      }
      
      // UINT8 outputs means score is out of 255
      final confidence = (maxScore / 255.0) * 100.0;
      final labelName = labels[maxScoreIndex];
      
      return {
        'label': labelName,
        'confidence': confidence,
      };
    } catch (e) {
      print("Inference error: $e");
      return null;
    }
  }
}
