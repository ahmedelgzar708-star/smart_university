import 'package:flutter/material.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  final List<Map<String, dynamic>> courses = const [
    {
      'name': 'Algorithms',
      'code': 'CS301',
      'hours': '3 Credit Hours',
      'icon': Icons.code,
    },
    {
      'name': 'Database Systems',
      'code': 'CS302',
      'hours': '3 Credit Hours',
      'icon': Icons.storage,
    },
    {
      'name': 'Web Development',
      'code': 'CS303',
      'hours': '3 Credit Hours',
      'icon': Icons.web,
    },
    {
      'name': 'Computer Networks',
      'code': 'CS304',
      'hours': '3 Credit Hours',
      'icon': Icons.wifi,
    },
    {
      'name': 'Mobile Application',
      'code': 'CS305',
      'hours': '3 Credit Hours',
      'icon': Icons.phone_android,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Courses',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: Colors.grey.shade200,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15),

              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF0FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  course['icon'],
                  color: const Color(0xFF3155D9),
                ),
              ),

              title: Text(
                course['name'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${course['code']} • ${course['hours']}',
                ),
              ),

              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),

              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${course['name']} selected',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}