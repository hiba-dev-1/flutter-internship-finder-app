import 'package:flutter/material.dart';
import 'internship_detail_screen.dart';
import 'internship_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Internship Finder"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 30),

            const Icon(
              Icons.work,
              size: 90,
            ),

            const SizedBox(height: 20),

            const Text(
              "Find Internship Opportunities",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => InternshipListScreen(),
                  ),
                );
              },
              child: const Text("View Internships"),
            ),
          ],
        ),
      ),
    );
  }
}