import 'package:flutter/material.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> savedItems = [
      {
        "title": "Computer Programming Book",
        "type": "Book",
      },
      {
        "title": "Database Management Notes",
        "type": "Notes",
      },
      {
        "title": "Networking Lab Manual",
        "type": "Lab Manual",
      },
      {
        "title": "5th Semester Syllabus",
        "type": "Syllabus",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved"),
      ),
      body: savedItems.isEmpty
          ? const Center(
        child: Text(
          "No Saved Items",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: savedItems.length,
        itemBuilder: (context, index) {
          final item = savedItems[index];

          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.bookmark),
              ),
              title: Text(item["title"]!),
              subtitle: Text(item["type"]!),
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