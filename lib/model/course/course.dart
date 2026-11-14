class Course {
  final int courseId;
  final String courseName;
  List<int> lessonsById = [];

  Course({
    required this.courseId, 
    required this.courseName, 
  });
}