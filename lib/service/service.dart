import '../model/course/course.dart';
import '../model/course/lesson.dart';
import '../model/student/student.dart';
import '../model/pet/pet.dart';

List<Student> students = [];
List<Course> courses = [];
List<Lesson> lessons = [];
List<Pet> pets = [];

// Helper functions
Student? _findStudentById(int id){
  return students.where((s) => s.studentId == id).firstOrNull;
}

Course? _findCourseById(int id){
  return courses.where((c) => c.courseId == id).firstOrNull;
}

Lesson? _findLessonById(int id){
  return lessons.where((l) => l.lessonId == id).firstOrNull;
}

Pet? _findPetById(int id){
  return pets.where((p) => p.petId == id).firstOrNull;
}

// Student side
void addStudent({ 
  required int id, 
  required String name,
}){
  Student? existingStudent = _findStudentById(id);
  if (existingStudent == null) throw Exception('Student already exist.');

  Student newStudent = Student(studentId: id, studentName: name);
  students.add(newStudent);
}

void deleteStudent(int id){
  Student? existingStudent = _findStudentById(id);
  if (existingStudent != null) throw Exception('Student doesn\'t exist.');

  students.removeWhere((s) => s.studentId == id);
}

// Course side
void addCourse(){

}

void deleteCourse(){

}

// Lesson side
void addLesson(){

}

void deleteLesson(){

}

// Pet side
void addPet(){

}

void deletePet(){

}

void changePet(){

}