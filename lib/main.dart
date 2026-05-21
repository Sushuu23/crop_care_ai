import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'home_page.dart';
import 'crop_selection_page.dart';
import 'crop_dashboard_screen.dart';
import 'upload_image_page.dart';
import 'disease_detection_page.dart';
import 'fertilizer_prediction_page.dart';
import 'chatbot_page.dart';
import 'history_page.dart';

void main() {
  runApp(const CropCareAI());
}

class CropCareAI extends StatelessWidget {
  const CropCareAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crop Care AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,
      ),

      // Start with splash screen
      home: const SplashScreen(),

      // Define named routes for static pages only
      routes: {
        '/home': (context) => const HomePage(),
        '/cropSelection': (context) => CropSelectionPage(),
        '/uploadImage': (context) => UploadImagePage(),
        '/diseaseDetection': (context) => DiseaseDetectionPage(),
        '/fertilizerPrediction': (context) => FertilizerPredictionPage(),
        '/chatbot': (context) => ChatbotPage(),
        '/history': (context) => HistoryPage(),
      },

      // Handle pages that require arguments (like CropDashboardScreen)
      onGenerateRoute: (settings) {
        if (settings.name == '/dashboard') {
          final args = settings.arguments as Map<String, dynamic>?;
          final selectedCrop = args?['selectedCrop'] ?? 'Unknown Crop';
          return MaterialPageRoute(
            builder: (context) =>
                CropDashboardScreen(selectedCrop: selectedCrop),
          );
        }
        return null;
      },
    );
  }
}
