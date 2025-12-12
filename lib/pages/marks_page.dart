import 'package:flutter/material.dart';

class MarksPage extends StatelessWidget {
  const MarksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final marks = [
      {"subject": "Mathematics", "score": 88},
      {"subject": "Physics", "score": 74},
      {"subject": "Chemistry", "score": 92},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Marks")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final m in marks)
            Card(
              child: ListTile(
                title: Text(m["subject"].toString()),
                trailing: Text(
                  m["score"].toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            )
        ],
      ),
    );
  }
}
