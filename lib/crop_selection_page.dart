import 'package:flutter/material.dart';
import 'crop_dashboard_screen.dart';

class CropSelectionPage extends StatefulWidget {
  const CropSelectionPage({super.key});

  @override
  State<CropSelectionPage> createState() => _CropSelectionPageState();
}

class _CropSelectionPageState extends State<CropSelectionPage> {
  final List<Map<String, String>> crops = [
    {"name": "Wheat", "emoji": "🌾"},
    {"name": "Rice", "emoji": "🍚"},
    {"name": "Corn", "emoji": "🌽"},
    {"name": "Tomato", "emoji": "🍅"},
    {"name": "Potato", "emoji": "🥔"},
    {"name": "Carrot", "emoji": "🥕"},
    {"name": "Apple", "emoji": "🍎"},
    {"name": "Banana", "emoji": "🍌"},
    {"name": "Grapes", "emoji": "🍇"},
    {"name": "Strawberry", "emoji": "🍓"},
    {"name": "Mango", "emoji": "🥭"},
    {"name": "Onion", "emoji": "🧅"},
    {"name": "Garlic", "emoji": "🧄"},
    {"name": "Cabbage", "emoji": "🥬"},
    {"name": "Pumpkin", "emoji": "🎃"},
    {"name": "Chili", "emoji": "🌶"},
    {"name": "Cucumber", "emoji": "🥒"},
    {"name": "Lettuce", "emoji": "🥗"},
    {"name": "Pear", "emoji": "🍐"},
    {"name": "Peach", "emoji": "🍑"},
    {"name": "Plum", "emoji": "🍑"},
    {"name": "Papaya", "emoji": "🫛"},
    {"name": "Coconut", "emoji": "🥥"},
    {"name": "Pineapple", "emoji": "🍍"},
    {"name": "Avocado", "emoji": "🥑"},
    {"name": "Broccoli", "emoji": "🥦"},
    {"name": "Cauliflower", "emoji": "🥦"},
    {"name": "Spinach", "emoji": "🥬"},
  ];

  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Select Crop',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              'Select the crop you are interested in',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: crops.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 20,
                childAspectRatio: 0.9,
              ),
              itemBuilder: (context, index) {
                final crop = crops[index];
                final isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () => setState(() => selectedIndex = index),
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? Colors.green.shade100
                              : Colors.grey.shade200,
                          border: Border.all(
                            color: isSelected
                                ? Colors.green.shade700
                                : Colors.transparent,
                            width: 2,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: Colors.green.withOpacity(0.3),
                                    blurRadius: 6,
                                    spreadRadius: 1,
                                  ),
                                ]
                              : [],
                        ),
                        child: Center(
                          child: Text(
                            crop['emoji']!,
                            style: const TextStyle(fontSize: 26),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        crop['name']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isSelected
                              ? Colors.green.shade700
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedIndex == null
                    ? Colors.grey.shade400
                    : Colors.green.shade700,
                padding: const EdgeInsets.symmetric(
                  horizontal: 70,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: selectedIndex == null
                  ? null
                  : () {
                      final selectedCrop = crops[selectedIndex!]['name']!;
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CropDashboardScreen(selectedCrop: selectedCrop),
                        ),
                      );
                    },
              child: const Text(
                'Continue',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
