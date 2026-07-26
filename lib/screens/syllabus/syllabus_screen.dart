import 'package:flutter/material.dart';

class SyllabusScreen extends StatelessWidget {
  const SyllabusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> syllabusList = [
      {
        'title': '1st Semester',
        'subtitle': 'All Subjects',
      },
      {
        'title': '2nd Semester',
        'subtitle': 'All Subjects',
      },
      {
        'title': '3rd Semester',
        'subtitle': 'All Subjects',
      },
      {
        'title': '4th Semester',
        'subtitle': 'All Subjects',
      },
      {
        'title': '5th Semester',
        'subtitle': 'All Subjects',
      },
      {
        'title': '6th Semester',
        'subtitle': 'All Subjects',
      },
      {
        'title': '7th Semester',
        'subtitle': 'All Subjects',
      },
      {
        'title': '8th Semester',
        'subtitle': 'All Subjects',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Syllabus"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: syllabusList.length,
        itemBuilder: (context, index) {
          final syllabus = syllabusList[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.description),
              ),
              title: Text(syllabus['title']!),
              subtitle: Text(syllabus['subtitle']!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // পরে PDF Open হবে
              },
            ),
          );
        },
      ),
    );
  }
}