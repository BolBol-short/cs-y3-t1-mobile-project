class Course {
  final int _courseId;
  final String courseName;
  List<int> lessonsById = [];

  Course({
    required this._courseId, 
    required this.courseName, 
  });

  int get id => _courseId;
  String get name => courseName;
}