import 'lesson.dart';

class Course {
  final int _courseId;
  final String courseName;
  final List<Lesson> _lessons;

  Course({
    required this._courseId,
    required this.courseName,
    required List<Lesson> lessons,
  }) : _lessons = List.unmodifiable(lessons);

  // getter
  int get id => _courseId;
  String get name => courseName;
  List<Lesson> get lessons => _lessons;
}
