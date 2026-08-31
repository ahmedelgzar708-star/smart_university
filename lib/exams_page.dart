import 'package:flutter/material.dart';

class ExamsPage extends StatelessWidget {
  const ExamsPage({super.key});

  final List<Map<String, String>> exams = const [
    {
      'subject': 'Algorithms',
      'date': '10 September 2026',
      'time': '10:00 AM',
      'room': 'Hall A',
    },
    {
      'subject': 'Database Systems',
      'date': '13 September 2026',
      'time': '12:00 PM',
      'room': 'Hall B',
    },
    {
      'subject': 'Web Development',
      'date': '16 September 2026',
      'time': '10:00 AM',
      'room': 'Hall C',
    },
    {
      'subject': 'Computer Networks',
      'date': '19 September 2026',
      'time': '01:00 PM',
      'room': 'Hall A',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Exam Schedule',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.assignment_outlined,
                      color: Color(0xFF3155D9),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        exam['subject']!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const Divider(height: 25),

                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(exam['date']!),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 18,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(exam['time']!),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(exam['room']!),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}