import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FertilizerPredictionPage extends StatefulWidget {
  @override
  _FertilizerPredictionPageState createState() =>
      _FertilizerPredictionPageState();
}

class _FertilizerPredictionPageState extends State<FertilizerPredictionPage> {
  String? disease;
  String? fertilizer;

  @override
  void initState() {
    super.initState();
    loadDisease();
  }

  Future<void> loadDisease() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    disease = prefs.getString('last_disease');
    if (disease != null) {
      setState(() {
        fertilizer = "Recommended: Nitrogen + Potassium mix for $disease";
      });
      prefs.setString('last_fertilizer', fertilizer!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Fertilizer Prediction"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: disease == null
            ? Text("Detect disease first!")
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  fertilizer ?? "No fertilizer suggestion available",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
      ),
    );
  }
}
