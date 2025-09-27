import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FacialEmotionScreen extends StatefulWidget {
  const FacialEmotionScreen({super.key});

  @override
  State<FacialEmotionScreen> createState() => _FacialEmotionScreenState();
}

class _FacialEmotionScreenState extends State<FacialEmotionScreen> {
  File? _imageFile;
  String? _emotionResult;
  bool _isLoading = false;

  final picker = ImagePicker();

  // Replace with your Face++ API details
  final String apiKey = 'JZRA8s0yArj0Ci4Kk5kmU4m1Zz7vQ';
  final String apiSecret = '0-JhUvpNRCX2kjgR4eljdQIrngmXz6J5';

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
        _emotionResult = null;
      });
      detectEmotion(_imageFile!);
    }
  }

  Future<void> detectEmotion(File imageFile) async {
    setState(() {
      _isLoading = true;
    });

    final uri = Uri.parse("https://api-us.faceplusplus.com/facepp/v3/detect");
    final request = http.MultipartRequest('POST', uri)
      ..fields['api_key'] = apiKey
      ..fields['api_secret'] = apiSecret
      ..fields['return_attributes'] = 'emotion'
      ..files
          .add(await http.MultipartFile.fromPath('image_file', imageFile.path));

    final response = await request.send();
    final resBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = json.decode(resBody);
      final emotions = data['faces'][0]['attributes']['emotion'];

      // Find the emotion with the highest confidence
      final highestEmotion =
          emotions.entries.reduce((a, b) => a.value > b.value ? a : b).key;

      setState(() {
        _emotionResult = highestEmotion;
        _isLoading = false;
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(
          content: Text(
              'Response : ${response.statusCode} --- ${response.reasonPhrase}')));

      setState(() {
        _emotionResult = 'Error detecting emotion';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Facial Emotion Detection")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _imageFile != null
                ? Image.file(_imageFile!, height: 200)
                : const Text("No image selected"),
            const SizedBox(height: 20),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
                    icon: const Icon(Icons.camera),
                    label: const Text("Scan Face"),
                    onPressed: pickImage,
                  ),
            const SizedBox(height: 20),
            if (_emotionResult != null)
              Text(
                "Detected Emotion: $_emotionResult",
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
