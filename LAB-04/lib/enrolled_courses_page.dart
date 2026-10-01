import 'package:flutter/material.dart';

class EnrolledCoursesPage extends StatelessWidget {
  final List<Map<String, String>> courses;

  const EnrolledCoursesPage({super.key, required this.courses});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enrolled Courses'),
        backgroundColor: const Color(0xFF064E43),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6.0),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Color(0xFFB2DFDB), width: 1),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFE0F2F1),
                child: Text(
                  course['code']!.substring(0, 3),
                  style: const TextStyle(
                    color: Color(0xFF064E43),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              title: Text(
                course['title']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Color(0xFF152C28),
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  '${course['code']} • ${course['credit']}\nInstructor: ${course['instructor']}',
                  style: const TextStyle(fontSize: 13, height: 1.3),
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Color(0xFF064E43),
              ),
            ),
          );
        },
      ),
    );
  }
}
