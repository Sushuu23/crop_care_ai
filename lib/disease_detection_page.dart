import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DiseaseDetectionPage extends StatefulWidget {
  @override
  _DiseaseDetectionPageState createState() => _DiseaseDetectionPageState();
}

class _DiseaseDetectionPageState extends State<DiseaseDetectionPage> {
  File? _image;
  String? _disease;

  @override
  void initState() {
    super.initState();
    loadImage();
  }

  Future<void> loadImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? path = prefs.getString('uploaded_image');
    if (path != null) {
      setState(() {
        _image = File(path);
        // Here you can integrate ML model or API call
        _disease = "Leaf Blight"; // Placeholder for detected disease
      });
      prefs.setString('last_disease', _disease!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Disease Detection"),
        backgroundColor: Colors.redAccent,
      ),
      body: Center(
        child: _image == null
            ? Text("No image uploaded yet!")
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.file(_image!, height: 200),
                  SizedBox(height: 20),
                  Text(
                    "Detected Disease: $_disease",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
      ),
    );
  }
}
