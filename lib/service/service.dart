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
  if (existingStudent != null) throw Exception('Student already exist.');

  Student newStudent = Student(studentId: id, studentName: name);
  students.add(newStudent);
}

void deleteStudent(int id){
  Student? existingStudent = _findStudentById(id);
  if (existingStudent == null) throw Exception('Student doesn\'t exist.');

  students.removeWhere((s) => s.studentId == id);
}

void addCoursetoStudent(int studentId, int courseId){
  Course? existingCourse = _findCourseById(courseId);
  if (existingCourse == null) throw Exception('Course doesn\'t exist!');

  Student? existingStudent = _findStudentById(studentId);
  if (existingStudent == null) throw Exception('Student doesn\'t exist.');

  // Check for course duplication in Student list of courses
  if (existingStudent.coursesById.contains(courseId)){
    throw Exception('Course is already added into Student!');
  }

  existingStudent.coursesById.add(existingCourse.courseId);
}

void removeCoursefromStudent(int studentId, int courseId){
  Course? existingCourse = _findCourseById(courseId);
  if (existingCourse == null) throw Exception('Course doesn\'t exist!');

  Student? existingStudent = _findStudentById(studentId);
  if (existingStudent == null) throw Exception('Student doesn\'t exist.');

  if (!existingStudent.coursesById.contains(courseId)){
    throw Exception('Course isn\'t added into Student!');
  }

  existingStudent.coursesById.removeWhere((c) => c == courseId);
}

void addPettoStudent(int studentId, int petId){
  Student? existingStudent = _findStudentById(studentId);
  if (existingStudent == null) throw Exception('Student doesn\'t exist.');

  Pet? existingPet = _findPetById(petId);
  if (existingPet == null) throw Exception('Pet doesn\'t exist!');

  if (existingStudent.petId != null) throw Exception('Student already has a pet!');

  existingStudent.petId = petId;
}

void removePetfromStudent(int studentId, int petId){
  Student? existingStudent = _findStudentById(studentId);
  if (existingStudent == null) throw Exception('Student doesn\'t exist.');

  Pet? existingPet = _findPetById(petId);
  if (existingPet == null) throw Exception('Pet doesn\'t exist!');

  if (existingStudent.petId == null) throw Exception('Student doesn\'t have a pet!');

  existingStudent.petId = null;
}

void changePetfromStudent(int studentId, int newPetId){
  Student? existingStudent = _findStudentById(studentId);
  if (existingStudent == null) throw Exception('Student doesn\'t exist.');

  Pet? existingPet = _findPetById(newPetId);
  if (existingPet == null) throw Exception('Pet doesn\'t exist!');

  if (existingStudent.petId == null) throw Exception('Student doesn\'t have a pet!');

  existingStudent.petId = newPetId;
}

// Course side
void addCourse({
  required int id,
  required String name,
}){
  Course? existingCourse = _findCourseById(id);
  if (existingCourse != null) throw Exception('Course already exists!');

  Course newCourse = Course(courseId: id, courseName: name);
  courses.add(newCourse);
}

void deleteCourse(int id){
  Course? existingCourse = _findCourseById(id);
  if (existingCourse == null) throw Exception('Course doesn\'t exist!');

  courses.removeWhere((c) => c.courseId == id);
}

// Lesson side
void addLesson({
  required int id,
  required String name,
}){
  Lesson? existingLesson = _findLessonById(id);
  if (existingLesson != null) throw Exception('Lesson aready exists!');

  Lesson newLesson = Lesson(lessonId: id, lessonName: name);
  lessons.add(newLesson);
}

void deleteLesson(int id){
  Lesson? existingLesson = _findLessonById(id);
  if (existingLesson == null) throw Exception('Lesson doesn\'t exist!');

  lessons.removeWhere((l) => l.lessonId == id);
}

// Pet side
void addPet({
  required int id,
  required String name,
}){
  Pet? existingPet = _findPetById(id);
  if (existingPet != null) throw Exception('Pet already exists!');
  
  Pet newPet = Pet(petId: id, petName: name);
  pets.add(newPet);
}

void deletePet(int id){
  Pet? existingPet = _findPetById(id);
  if (existingPet == null) throw Exception('Pet doesn\'t exists!');

  pets.removeWhere((p) => p.petId == id);
}