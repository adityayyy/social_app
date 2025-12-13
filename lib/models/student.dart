import 'subject.dart';

class Student {
  final String id;
  final String name;
  final String usn;
  final List<Subject> subjects;

  Student({
    required this.id,
    required this.name,
    required this.usn,
    this.subjects = const [],
  });

  Student copyWith({
    List<Subject>? subjects,
  }) {
    return Student(
      id: id,
      name: name,
      usn: usn,
      subjects: subjects ?? this.subjects,
    );
  }
}
