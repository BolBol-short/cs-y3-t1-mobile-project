import '../course/course.dart';
import '../pet/pet.dart';

class Student {
  final int studentId;
  final String studentName;
  List<int> coursesById = [];
  int? petId;
  int coins;
  int exp;

  Student({ 
    required this.studentId, 
    required this.studentName, 
    this.coins = 0,
    this.exp = 0,
  });
}