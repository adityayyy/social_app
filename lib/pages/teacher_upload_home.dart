import 'package:flutter/material.dart';

class TeacherUploadPage extends StatefulWidget {
  final String studentName;
  final String studentId;

  const TeacherUploadPage({
    super.key,
    required this.studentName,
    required this.studentId,
  });

  @override
  State<TeacherUploadPage> createState() => _TeacherUploadPageState();
}

class _TeacherUploadPageState extends State<TeacherUploadPage> {
  final _marks = TextEditingController();
  final _remarks = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Upload for ${widget.studentName}"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            TextField(
              controller: _marks,
              decoration: const InputDecoration(
                labelText: "Enter Marks",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 14),

            TextField(
              controller: _remarks,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Remarks",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              icon: const Icon(Icons.upload),
              label: const Text("Upload"),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Uploaded (mock)!")),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
