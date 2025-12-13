import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/student_marks.dart';

final studentMarksProvider =
StateNotifierProvider<StudentMarksService, Map<String, StudentMarks>>(
      (ref) => StudentMarksService(),
);

class StudentMarksService
    extends StateNotifier<Map<String, StudentMarks>> {
  StudentMarksService() : super({});

  StudentMarks getMarks(String studentId) {
    return state[studentId] ?? StudentMarks();
  }

  void updateMarks(String studentId, StudentMarks marks) {
    state = {
      ...state,
      studentId: marks,
    };
  }
}
