import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/student.dart';
import '../models/student_marks.dart';
import '../services/student_marks_service.dart';

class StudentMarksPage extends ConsumerStatefulWidget {
  final Student student;

  const StudentMarksPage({super.key, required this.student});

  @override
  ConsumerState<StudentMarksPage> createState() =>
      _StudentMarksPageState();
}

class _StudentMarksPageState
    extends ConsumerState<StudentMarksPage> {
  late StudentMarks marks;

  final ia1 = TextEditingController();
  final ia2 = TextEditingController();
  final ia3 = TextEditingController();
  final internal = TextEditingController();
  final sem = TextEditingController();

  @override
  void initState() {
    super.initState();
    marks = ref.read(studentMarksProvider.notifier)
        .get(widget.student.id);

    ia1.text = marks.ia1.toString();
    ia2.text = marks.ia2.toString();
    ia3.text = marks.ia3.toString();
    internal.text = marks.internal.toString();
    sem.text = marks.semester.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.student.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _field("IA 1", ia1),
            _field("IA 2", ia2),
            _field("IA 3", ia3),
            _field("Final Internal", internal),
            _field("Final Semester", sem),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                child: const Text("Save Marks"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void _save() {
    ref.read(studentMarksProvider.notifier).save(
      widget.student.id,
      StudentMarks(
        ia1: int.tryParse(ia1.text) ?? 0,
        ia2: int.tryParse(ia2.text) ?? 0,
        ia3: int.tryParse(ia3.text) ?? 0,
        internal: int.tryParse(internal.text) ?? 0,
        semester: int.tryParse(sem.text) ?? 0,
      ),
    );

    Navigator.pop(context);
  }
}
