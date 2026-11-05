class Course {
  final int courseId;
  final String courseName;
  List lessonsById = [];

  Course({
    required this.courseId, 
    required this.courseName, 
    required this.lessonsById 
  });
}