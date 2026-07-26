import 'package:flutter/material.dart';

class LabManualScreen extends StatelessWidget {
  const LabManualScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> labManuals = [
      {
        'title': 'Programming in C Lab',
        'semester': '1st Semester',
      },
      {
        'title': 'Digital Electronics Lab',
        'semester': '3rd Semester',
      },
      {
        'title': 'Database Management Lab',
        'semester': '5th Semester',
      },
      {
        'title': 'Computer Networking Lab',
        'semester': '6th Semester',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab Manuals'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: labManuals.length,
        itemBuilder: (context, index) {
          final lab = labManuals[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.science),
              ),
              title: Text(lab['title']!),
              subtitle: Text(lab['semester']!),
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