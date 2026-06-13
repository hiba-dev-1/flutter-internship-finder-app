import 'package:flutter/material.dart';
import '../data/internships_data.dart';
import '../models/internship.dart';
import 'internship_detail_screen.dart';
import 'internship_list_screen.dart';

class InternshipListScreen extends StatefulWidget {
  const InternshipListScreen({super.key});

  @override
  State<InternshipListScreen> createState() =>
      _InternshipListScreenState();
}

class _InternshipListScreenState
    extends State<InternshipListScreen> {

  String searchText = '';

  @override
  Widget build(BuildContext context) {

    List<Internship> filteredList =
    internships.where((internship) {

      return internship.company
          .toLowerCase()
          .contains(searchText.toLowerCase()) ||
          internship.role
              .toLowerCase()
              .contains(searchText.toLowerCase());

    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Internships"),
      ),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search Internship",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredList.length,
              itemBuilder: (context, index) {

                final internship =
                filteredList[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(
                        internship.company),
                    subtitle:
                    Text(internship.role),
                    trailing: const Icon(
                        Icons.arrow_forward),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              InternshipDetailScreen(
                                internship:
                                internship,
                              ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
