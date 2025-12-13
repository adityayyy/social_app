import 'package:flutter/material.dart';
import 'teacher_subject_marks_page.dart';

class StudentSubjectsPage extends StatefulWidget {
  final String studentName;

  const StudentSubjectsPage({super.key, required this.studentName});

  @override
  State<StudentSubjectsPage> createState() => _StudentSubjectsPageState();
}

class _StudentSubjectsPageState extends State<StudentSubjectsPage> {
  final List<String> subjects = ['Maths', 'Physics', 'Chemistry'];

  /// subject -> marks map
  final Map<String, Map<String, int>> subjectMarks = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.studentName),
      ),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          final marks = subjectMarks[subject];

          return Column(
            children: [
              ListTile(
                title: Text(subject),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () async {
                    final result = await Navigator.push<Map<String, int>>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TeacherSubjectMarksPage(
                          studentName: widget.studentName,
                          subject: subject,
                          existingMarks: marks,
                        ),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        subjectMarks[subject] = result;
                      });
                    }
                  },
                ),
              ),

              /// 👇 SHOW MARKS BELOW SUBJECT
              if (marks != null)
                Padding(
                  padding: const EdgeInsets.only(left: 16, bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("IA 1: ${marks['ia1']}"),
                      Text("IA 2: ${marks['ia2']}"),
                      Text("IA 3: ${marks['ia3']}"),
                      Text("Internal: ${marks['internal']}"),
                      Text("Semester: ${marks['semester']}"),
                    ],
                  ),
                ),

              const Divider()
            ],
          );
        },
      ),
    );
  }
}
