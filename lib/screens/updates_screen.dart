// screens/updates_screen.dart
import 'package:flutter/material.dart';

class UpdatesScreen extends StatelessWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text("Updates Screen", style: TextStyle(fontSize: 25)),
      ),
    );
  }
}
