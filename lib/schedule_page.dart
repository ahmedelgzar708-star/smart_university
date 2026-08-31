import 'package:flutter/material.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  final List<Map<String, String>> classes = const [
    {
      'day': 'Sunday',
      'subject': 'Algorithms',
      'time': '10:00 AM - 12:00 PM',
      'room': 'Room 204',
    },
    {
      'day': 'Monday',
      'subject': 'Database',
      'time': '11:00 AM - 01:00 PM',
      'room': 'Room 101',
    },
    {
      'day': 'Tuesday',
      'subject': 'Web Development',
      'time': '01:00 PM - 03:00 PM',
      'room': 'Lab 3',
    },
    {
      'day': 'Wednesday',
      'subject': 'Computer Networks',
      'time': '10:00 AM - 12:00 PM',
      'room': 'Room 305',
    },
    {
      'day': 'Thursday',
      'subject': 'Mobile Application',
      'time': '12:00 PM - 02:00 PM',
      'room': 'Lab 2',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Schedule',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: classes.length,
        itemBuilder: (context, index) {
          final item = classes[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Colors.white,
              border: Border.all(
                color: Colors.grey.shade200,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 65,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF0FF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      Text(
                        item['day']!.substring(0, 3),
                        style: const TextStyle(
                          color: Color(0xFF3155D9),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Icon(
                        Icons.school,
                        color: Color(0xFF3155D9),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['subject']!,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['time']!,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item['room']!,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}