import 'package:flutter/material.dart';

import 'teacher_student_detail_page.dart';

class TeacherStudentsPage extends StatefulWidget {
  const TeacherStudentsPage({super.key});

  @override
  State<TeacherStudentsPage> createState() => _TeacherStudentsPageState();
}

class _TeacherStudentsPageState extends State<TeacherStudentsPage> {
  final List<Map<String, String>> students = [];

  void _addStudent() async {
    final nameController = TextEditingController();
    final rollController = TextEditingController();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Student Name"),
            ),
            TextField(
              controller: rollController,
              decoration: const InputDecoration(labelText: "Roll No"),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                setState(() {
                  students.add({
                    "name": nameController.text.trim(),
                    "roll": rollController.text.trim(),
                  });
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Students"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addStudent,
        child: const Icon(Icons.add),
      ),
      body: students.isEmpty
          ? const Center(child: Text("No students added"))
          : ListView.builder(
        itemCount: students.length,
        itemBuilder: (_, i) {
          final s = students[i];
          return ListTile(
            title: Text(s["name"]!),
            subtitle: Text("Roll: ${s["roll"]}"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TeacherStudentDetailPage(
                    studentName: s["name"]!,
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
