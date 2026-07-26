import 'package:flutter/material.dart';
import 'semester_screen.dart';

class DepartmentScreen extends StatelessWidget {
  const DepartmentScreen({super.key});

  static const List<Map<String, dynamic>> departments = [
    {
      "name": "Computer Science",
      "id": "cst",
      "icon": Icons.computer,
    },
    {
      "name": "Civil Technology",
      "id": "civil",
      "icon": Icons.apartment,
    },
    {
      "name": "Electrical Technology",
      "id": "electrical",
      "icon": Icons.electric_bolt,
    },
    {
      "name": "Electronics Technology",
      "id": "electronics",
      "icon": Icons.memory,
    },
    {
      "name": "Mechanical Technology",
      "id": "mechanical",
      "icon": Icons.precision_manufacturing,
    },
    {
      "name": "Automobile Technology",
      "id": "automobile",
      "icon": Icons.directions_car,
    },
    {
      "name": "Power Technology",
      "id": "power",
      "icon": Icons.bolt,
    },
    {
      "name": "Architecture Technology",
      "id": "architecture",
      "icon": Icons.architecture,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Select Department",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: departments.length,
        itemBuilder: (context, index) {
          final dept = departments[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SemesterScreen(
                      departmentId: dept["id"],
                      departmentName: dept["name"],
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
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.35),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [

                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.amber,
                      child: Icon(
                        dept["icon"],
                        color: Colors.black,
                        size: 28,
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: Text(
                        dept["name"],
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