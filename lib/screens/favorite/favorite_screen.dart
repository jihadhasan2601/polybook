import 'package:flutter/material.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> favorites = [
      {
        'title': 'Computer Programming',
        'type': 'Book',
      },
      {
        'title': 'Database Notes',
        'type': 'Notes',
      },
      {
        'title': 'Networking Lab Manual',
        'type': 'Lab Manual',
      },
      {
        'title': '5th Semester Syllabus',
        'type': 'Syllabus',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite"),
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          "No Favorite Items",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final item = favorites[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.favorite),
              ),
              title: Text(item['title']!),
              subtitle: Text(item['type']!),
              trailing: IconButton(
                icon: const Icon(
                  Icons.favorite,
                  color: Colors.red,
                ),
                onPressed: () {
                  // পরে Remove Favorite হবে
                },
              ),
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