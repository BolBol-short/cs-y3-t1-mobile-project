import 'question.dart';

class Lesson {
  final int _lessonId;
  final String lessonName;
  final String theory;
  // A worked example shown after the theory.
  final String sample;
  final List<Question> _questions;
  final int rewardCoins;
  final int rewardExp;
  // Progress lives in the lesson because the app has one student per device.
  bool _theoryRead = false;
  int _timesCompleted = 0;

  Lesson({
    required this._lessonId,
    required this.lessonName,
    required this.theory,
    required this.sample,
    required List<Question> questions,
    required this.rewardCoins,
    required this.rewardExp,
  }) : _questions = List.unmodifiable(questions);

  // getter
  int get id => _lessonId;
  String get name => lessonName;
  List<Question> get questions => _questions;
  bool get theoryRead => _theoryRead;
  int get timesCompleted => _timesCompleted;
  bool get completed => _timesCompleted > 0;

  void markTheoryRead() => _theoryRead = true;
  void markCompleted() => _timesCompleted++;
}
