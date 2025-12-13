import 'package:flutter/material.dart';

class TeacherSubjectMarksPage extends StatefulWidget {
  final String studentName;
  final String subject;
  final Map<String, int>? existingMarks;

  const TeacherSubjectMarksPage({
    super.key,
    required this.studentName,
    required this.subject,
    this.existingMarks,
  });

  @override
  State<TeacherSubjectMarksPage> createState() =>
      _TeacherSubjectMarksPageState();
}

class _TeacherSubjectMarksPageState
    extends State<TeacherSubjectMarksPage> {
  late TextEditingController ia1;
  late TextEditingController ia2;
  late TextEditingController ia3;
  late TextEditingController internal;
  late TextEditingController semester;

  @override
  void initState() {
    super.initState();
    ia1 = TextEditingController(
        text: widget.existingMarks?['ia1']?.toString() ?? '');
    ia2 = TextEditingController(
        text: widget.existingMarks?['ia2']?.toString() ?? '');
    ia3 = TextEditingController(
        text: widget.existingMarks?['ia3']?.toString() ?? '');
    internal = TextEditingController(
        text: widget.existingMarks?['internal']?.toString() ?? '');
    semester = TextEditingController(
        text: widget.existingMarks?['semester']?.toString() ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subject),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _field("IA 1", ia1),
            _field("IA 2", ia2),
            _field("IA 3", ia3),
            _field("Final Internal", internal),
            _field("Semester Marks", semester),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  'ia1': int.tryParse(ia1.text) ?? 0,
                  'ia2': int.tryParse(ia2.text) ?? 0,
                  'ia3': int.tryParse(ia3.text) ?? 0,
                  'internal': int.tryParse(internal.text) ?? 0,
                  'semester': int.tryParse(semester.text) ?? 0,
                });
              },
              child: const Text("Save Marks"),
            )
          ],
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
