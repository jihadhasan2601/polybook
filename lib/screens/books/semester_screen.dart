import 'package:flutter/material.dart';
import 'book_list_screen.dart';

class SemesterScreen extends StatelessWidget {
  final String departmentId;
  final String departmentName;

  const SemesterScreen({
    super.key,
    required this.departmentId,
    required this.departmentName,
  });

  @override
  Widget build(BuildContext context) {
    final semesters = [
      {"id": "sem1", "name": "1st Semester"},
      {"id": "sem2", "name": "2nd Semester"},
      {"id": "sem3", "name": "3rd Semester"},
      {"id": "sem4", "name": "4th Semester"},
      {"id": "sem5", "name": "5th Semester"},
      {"id": "sem6", "name": "6th Semester"},
      {"id": "sem7", "name": "7th Semester"},
    ];

    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        elevation: 0,
        centerTitle: true,
        title: Text(
          departmentName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: semesters.length,
        itemBuilder: (context, index) {
          final semester = semesters[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookListScreen(
                      departmentId: departmentId,
                      semesterId: semester["id"]!,
                      semesterName: semester["name"]!,
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xff1F1F1F),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.amber.withOpacity(.4),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.amber,
                      child: Text(
                        "${index + 1}",
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: Text(
                        semester["name"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.amber,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}