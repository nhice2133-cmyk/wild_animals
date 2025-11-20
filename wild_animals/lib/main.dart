import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animal Scanner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ScannerPage(),
    );
  }
}

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  File? _image;
  final picker = ImagePicker();

  Interpreter? _interpreter;
  List<String>? _labels;

  String _resultText = "Pick an image to scan";
  bool _isBusy = false;

  @override
  void initState() {
    super.initState();
    _loadModel();
    _loadLabels();
  }

  Future<void> _loadModel() async {
    try {
      // FIX: remove "assets/"
      _interpreter = await Interpreter.fromAsset('model_unquant.tflite');
      print('Model loaded successfully');
    } catch (e) {
      print('Failed to load model: $e');
    }
  }

  Future<void> _loadLabels() async {
    try {
      final labelData = await rootBundle.loadString('assets/labels.txt');

      _labels = labelData
          .split('\n')
          .map((line) => line.replaceAll(RegExp(r'^\d+\s*'), '').trim())
          .where((label) => label.isNotEmpty)
          .toList();

      print('Labels loaded: $_labels');
    } catch (e) {
      print('Failed to load labels: $e');
    }
  }

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    if (_isBusy) return;

    setState(() => _isBusy = true);

    try {
      final picked = await picker.pickImage(source: source);
      if (picked != null) {
        setState(() => _image = File(picked.path));
        await _classifyImage(_image!);
      }
    } catch (e) {
      print("Error picking image: $e");
    }

    setState(() => _isBusy = false);
  }

  Future<void> _classifyImage(File imageFile) async {
    if (_interpreter == null || _labels == null) {
      setState(() => _resultText = "Model not loaded!");
      return;
    }

    final rawImage = img.decodeImage(imageFile.readAsBytesSync());
    if (rawImage == null) return;

    final resizedImage = img.copyResize(rawImage, width: 224, height: 224);

    var inputBytes = Float32List(224 * 224 * 3);
    int index = 0;

    for (int y = 0; y < 224; y++) {
      for (int x = 0; x < 224; x++) {
        final pixel = resizedImage.getPixel(x, y);
        inputBytes[index++] = pixel.r / 255.0;
        inputBytes[index++] = pixel.g / 255.0;
        inputBytes[index++] = pixel.b / 255.0;
      }
    }

    final input = inputBytes.reshape([1, 224, 224, 3]);
    final output = List.filled(_labels!.length, 0.0).reshape([1, _labels!.length]);

    _interpreter!.run(input, output);

    List<double> scores = List<double>.from(output[0]);
    final maxScore = scores.reduce((a, b) => a > b ? a : b);
    final maxIndex = scores.indexOf(maxScore);

    setState(() {
      _resultText =
          "${_labels![maxIndex]}\nConfidence: ${(maxScore * 100).toStringAsFixed(1)}%";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animal Classifier')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_image != null)
              Container(
                height: 300,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.file(_image!),
              )
            else
              const Icon(Icons.image, size: 100, color: Colors.grey),
            const SizedBox(height: 20),
            Text(
              _resultText,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            if (_isBusy) const CircularProgressIndicator(),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () => _pickImage(ImageSource.camera),
            child: const Icon(Icons.camera_alt),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () => _pickImage(ImageSource.gallery),
            child: const Icon(Icons.photo_library),
          ),
        ],
      ),
    );
  }
}
