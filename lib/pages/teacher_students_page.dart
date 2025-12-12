import 'package:flutter/material.dart';
import 'teacher_upload_page.dart';

class TeacherStudentsPage extends StatelessWidget {
  const TeacherStudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mockStudents = [
      {"id": "1", "name": "Alice", "roll": "ST001"},
      {"id": "2", "name": "Bob", "roll": "ST002"},
      {"id": "3", "name": "Charlie", "roll": "ST003"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Students")),
      body: ListView.builder(
        itemCount: mockStudents.length,
        itemBuilder: (_, i) {
          final s = mockStudents[i];

          return Card(
            child: ListTile(
              title: Text(s["name"]!),
              subtitle: Text("Roll No: ${s['roll']}"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TeacherUploadPage(
                      studentName: s["name"]!,
                      studentId: s["id"]!,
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
