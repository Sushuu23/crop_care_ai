import 'package:flutter/material.dart';

class ChatbotPage extends StatefulWidget {
  @override
  _ChatbotPageState createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> messages = [];

  void sendMessage() {
    String userMsg = _controller.text.trim();
    if (userMsg.isEmpty) return;

    setState(() {
      messages.add({"sender": "user", "text": userMsg});
      _controller.clear();
    });

    // Simple AI logic
    String reply;
    if (userMsg.toLowerCase().contains("fertilizer")) {
      reply = "Use balanced NPK fertilizer for healthy growth 🌱";
    } else if (userMsg.toLowerCase().contains("disease")) {
      reply = "Try spraying fungicide after identifying the disease 🦠";
    } else if (userMsg.toLowerCase().contains("hello")) {
      reply = "Hello 👋! How can I help your crops today?";
    } else {
      reply =
          "I'm your CropCare assistant! Ask me about crops, diseases, or fertilizers 🌾";
    }

    setState(() {
      messages.add({"sender": "bot", "text": reply});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chatbot"), backgroundColor: Colors.blue),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                bool isUser = messages[index]["sender"] == "user";
                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isUser
                          ? Colors.green.shade100
                          : Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(messages[index]["text"]!),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(hintText: "Ask me anything..."),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.green),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
