// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:whatsapp_chat/widgets/chat_tile.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final List<Map<String, String>> chats = [
    {"name": "Sherindil", "message": "Flutter Project", "time": "10:07"},
    {"name": "Family", "message": "Dinner is ready!", "time": "10:12"},
    {"name": "Flutter Intern", "message": "Meeting Today", "time": "9:55"},
    {"name": "Akbar", "message": "How are you?", "time": "Yesterday"},
    {"name": "Ali", "message": "Where are you?", "time": "Yesterday"},
    {"name": "Ahmed", "message": "Let's start coding.", "time": "8:30"},
    {"name": "Hamza", "message": "See you tomorrow.", "time": "7:45"},
    {"name": "Usman", "message": "Assignment completed.", "time": "6:20"},
    {"name": "Bilal", "message": "Call me when free.", "time": "5:15"},
    {"name": "uzair", "message": "Good Morning 😊", "time": "8:00"},
    {"name": "imran", "message": "Thank you!", "time": "Monday"},
    {"name": "Talha Sir", "message": "Submit your project.", "time": "Sunday"},
    {
      "name": "University Group",
      "message": "Exam schedule uploaded.",
      "time": "Saturday",
    },
    {
      "name": "CS Class",
      "message": "Today's lecture is online.",
      "time": "Friday",
    },
    {
      "name": "Flutter Community",
      "message": "New Flutter 4.0 features!",
      "time": "Thursday",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "WhatsApp",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          Icon(Icons.camera_alt_outlined),
          SizedBox(width: 20),
          Icon(Icons.more_vert),
          SizedBox(width: 20),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60.0),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search...',
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          return ChatTile(
            name: chats[index]["name"]!,
            message: chats[index]["message"]!,
            time: chats[index]["time"]!,
          );
        },
      ),
    );
  }
}
