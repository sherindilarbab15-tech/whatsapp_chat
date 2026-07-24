// main.dart
import 'package:flutter/material.dart';
import 'package:whatsapp_chat/screens/BottomNavScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "WhatsApp",
      home: const BottomNavScreen(),
    );
  }
}
