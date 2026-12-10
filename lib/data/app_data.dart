import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/market/market.dart';
import 'package:cs_y3_t1_mobile_project/model/pet/pet.dart';
import 'package:cs_y3_t1_mobile_project/model/student/student.dart';

import 'seed_data.dart';

// Everything the app works on, built once in main(), because services compare objects, not names.
class AppData {
  final Student student = buildStudent();
  final List<Course> courses = [buildLinearAlgebraCourse(), buildDiscreteMathCourse()];
  final Market market = buildMarket();
  int _nextPetId = 1;

  Pet newPet(String name) => Pet(petId: _nextPetId++, petName: name);
}