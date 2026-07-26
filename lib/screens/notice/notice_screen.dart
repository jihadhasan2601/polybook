import 'package:flutter/material.dart';

class NoticeScreen extends StatelessWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> notices = [
      {
        'title': 'Mid Term Exam Routine Published',
        'date': '15 July 2026',
      },
      {
        'title': 'Class Suspension Notice',
        'date': '12 July 2026',
      },
      {
        'title': 'Industrial Training Registration',
        'date': '08 July 2026',
      },
      {
        'title': 'Semester Final Form Fill-up',
        'date': '05 July 2026',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notice'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notices.length,
        itemBuilder: (context, index) {
          final notice = notices[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.campaign),
              ),
              title: Text(notice['title']!),
              subtitle: Text(notice['date']!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // পরে Notice Details Screen খুলবে
              },
            ),
          );
        },
      ),
    );
  }
}