import 'package:flutter/material.dart';

import 'teacher_subject_marks_page.dart';

class TeacherStudentDetailPage extends StatelessWidget {
  final String studentName;

  const TeacherStudentDetailPage({super.key, required this.studentName});

  @override
  Widget build(BuildContext context) {
    final subjects = ["Maths", "Physics", "Chemistry"];

    return Scaffold(
      appBar: AppBar(
        title: Text(studentName),
      ),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (_, i) {
          return ListTile(
            title: Text(subjects[i]),
            trailing: const Icon(Icons.edit),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TeacherSubjectMarksPage(
                    subject: subjects[i],
                    studentName: studentName,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
