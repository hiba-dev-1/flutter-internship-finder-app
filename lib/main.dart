import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/navigation_screen.dart';

void main() {
  runApp(const InternshipFinderApp());
}

class InternshipFinderApp extends StatelessWidget {
  const InternshipFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Internship Finder',
      home: const NavigationScreen(),
    );
  }
}