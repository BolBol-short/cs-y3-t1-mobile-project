import 'dart:collection';

import '../course/course.dart';
import '../market/treat.dart';
import '../pet/pet.dart';
import 'reminder.dart';

class Student {
  static const int expPerLevel = 100;

  final int _studentId;
  final String studentName;
  int _coins;
  int _exp;
  Pet? _pet;
  // The treat waiting in the pet's feeding bowl, if any.
  Treat? _bowl;
  Reminder? _reminder;
  final List<Course> _courses = [];
  // treat id -> how many of that treat the student owns
  final Map<int, int> _treats = {};

  Student({
    required this._studentId,
    required this.studentName,
    this._coins = 0,
    this._exp = 0,
  });

  // getter
  int get id => _studentId;
  String get name => studentName;
  int get coins => _coins;
  int get exp => _exp;
  int get level => _exp ~/ expPerLevel + 1;
  Pet? get pet => _pet;
  Treat? get bowl => _bowl;
  Reminder? get reminder => _reminder;
  List<Course> get courses => UnmodifiableListView(_courses);

  int treatCount(Treat treat) => _treats[treat.id] ?? 0;

  // Services check the rules first, then call these to change the student.
  void addCourse(Course course) => _courses.add(course);
  void removeCourse(Course course) => _courses.remove(course);

  void addReward(int coins, int exp) {
    _coins += coins;
    _exp += exp;
  }

  void spendCoins(int amount) => _coins -= amount;
  void addTreats(Treat treat, int quantity) => _treats[treat.id] = treatCount(treat) + quantity;
  void removeTreat(Treat treat) => _treats[treat.id] = treatCount(treat) - 1;

  void assignPet(Pet pet) => _pet = pet;
  void removePet() => _pet = null;
  void fillBowl(Treat treat) => _bowl = treat;
  void emptyBowl() => _bowl = null;
  void setReminder(Reminder reminder) => _reminder = reminder;
}
