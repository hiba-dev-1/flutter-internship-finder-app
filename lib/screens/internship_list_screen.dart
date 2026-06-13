import 'package:flutter/material.dart';
import '../models/internship.dart';

class InternshipDetailScreen extends StatelessWidget {
  final Internship internship;

  const InternshipDetailScreen({
    super.key,
    required this.internship,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(internship.company),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              internship.company,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              internship.role,
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            Text(
              internship.description,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}