import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About"),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          "Internship Finder App\n\n"
              "Created by Hiba.\n\n"
              "This app helps students find internships and prepare for their careers.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}