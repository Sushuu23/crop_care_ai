import 'package:flutter/material.dart';
import 'upload_image_page.dart';
import 'disease_detection_page.dart';
import 'fertilizer_prediction_page.dart';
import 'chatbot_page.dart';
import 'history_page.dart';

class CropDashboardScreen extends StatelessWidget {
  final String selectedCrop;

  const CropDashboardScreen({Key? key, required this.selectedCrop})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<_DashboardItem> items = [
      _DashboardItem(
        title: 'Upload Image',
        icon: Icons.cloud_upload,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UploadImagePage()),
          );
        },
      ),
      _DashboardItem(
        title: 'Disease Detection',
        icon: Icons.local_hospital,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DiseaseDetectionPage()),
          );
        },
      ),
      _DashboardItem(
        title: 'Fertilizer Prediction',
        icon: Icons.grass,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FertilizerPredictionPage()),
          );
        },
      ),
      _DashboardItem(
        title: 'Chatbot',
        icon: Icons.chat_bubble_outline,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ChatbotPage()),
          );
        },
      ),
      _DashboardItem(
        title: 'History',
        icon: Icons.history,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HistoryPage()),
          );
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '$selectedCrop Dashboard',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2x3 grid layout
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: item.onTap,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.icon, size: 50, color: Colors.green.shade800),
                    const SizedBox(height: 12),
                    Text(
                      item.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DashboardItem {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  _DashboardItem({
    required this.title,
    required this.icon,
    required this.onTap,
  });
}
