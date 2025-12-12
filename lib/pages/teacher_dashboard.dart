import 'package:flutter/material.dart';
import 'marks_upload_page.dart';

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UniLoop')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.school)),
              title: Text('CS101 — Intro to CS', style: Theme.of(context).textTheme.titleLarge),
              subtitle: const Text('Semester 1 • Section A'),
              trailing: ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MarksUploadPage())), child: const Text('Upload')),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: 6,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                return ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text('Student ${i + 1}'),
                  subtitle: const Text('Submitted assignment'),
                  trailing: IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
