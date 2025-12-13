import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/student.dart';
import '../services/teacher_students_service.dart';
import 'student_marks_page.dart';

class TeacherStudentsPage extends ConsumerWidget {
  const TeacherStudentsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final students = ref.watch(teacherStudentsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Students")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addStudent(context, ref),
        child: const Icon(Icons.add),
      ),
      body: students.isEmpty
          ? const Center(child: Text("No students added"))
          : ListView.builder(
        itemCount: students.length,
        itemBuilder: (_, i) {
          final s = students[i];
          return ListTile(
            title: Text(s.name),
            subtitle: Text("Roll: ${s.roll}"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StudentMarksPage(student: s),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _addStudent(BuildContext context, WidgetRef ref) {
    final name = TextEditingController();
    final roll = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: roll, decoration: const InputDecoration(labelText: "Roll / USN")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (name.text.isNotEmpty && roll.text.isNotEmpty) {
                ref.read(teacherStudentsProvider.notifier)
                    .addStudent(name.text.trim(), roll.text.trim());
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}
