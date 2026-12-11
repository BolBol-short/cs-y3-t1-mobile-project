import '../model/course/course.dart';
import '../model/course/lesson.dart';
import '../model/course/question.dart';
import '../model/student/student.dart';

class LearningService {
  // theory exp percent
  static const int theoryExpPercent = 20;
  // replay reward
  static const int replayRewardPercent = 25;
  // pet gets hungry after the lesson
  static const int lessonHunger = 15;
  // a lesson finished after a redo pays this percent of the assignment XP
  static const int redoExpPercent = 50;

  void enrollCourse(Student student, Course course) {
    if (student.courses.contains(course)) {
      throw Exception('Student is already enrolled in this course!');
    }

    student.addCourse(course);
  }

  void dropCourse(Student student, Course course) {
    if (!student.courses.contains(course)) {
      throw Exception('Student isn\'t enrolled in this course!');
    }

    student.removeCourse(course);
  }

  int _theoryExp(Lesson lesson) => lesson.rewardExp * theoryExpPercent ~/ 100;

  bool readTheory(Student student, Course course, Lesson lesson) {
    _checkLessonAccess(student, course, lesson);
    if (lesson.theoryRead) return false;

    int oldLevel = student.level;
    student.addReward(0, _theoryExp(lesson));
    lesson.markTheoryRead();

    return student.level > oldLevel;
  }

  bool checkAnswer(Question question, int choiceIndex) {
    if (choiceIndex < 0 || choiceIndex >= question.choices.length) {
      throw Exception('Answer is not one of the choices!');
    }

    return question.isCorrect(choiceIndex);
  }

  // Indexes of the questions answered wrong, so they can be asked again at the end.
  List<int> wrongAnswers(Lesson lesson, List<int> answers) {
    if (answers.length != lesson.questions.length) {
      throw Exception('Every question must be answered!');
    }

    List<int> wrong = [];
    for (int i = 0; i < answers.length; i++) {
      if (!checkAnswer(lesson.questions[i], answers[i])) wrong.add(i);
    }

    return wrong;
  }

  // Returns true when the reward makes the student level up.
  bool completeLesson(
    Student student,
    Course course,
    Lesson lesson,
    List<int> answers, {
    bool redone = false,
  }) {
    _checkLessonAccess(student, course, lesson);
    if (!lesson.theoryRead) throw Exception('Theory must be read first!');
    if (wrongAnswers(lesson, answers).isNotEmpty) {
      throw Exception('Lesson not passed, some answers are wrong!');
    }

    int percent = lesson.completed ? replayRewardPercent : 100;
    int oldLevel = student.level;
    int assignmentExp =
        (lesson.rewardExp - _theoryExp(lesson)) * percent ~/ 100;
    if (redone) {
      assignmentExp = assignmentExp * redoExpPercent ~/ 100;
    }

    student.addReward(lesson.rewardCoins * percent ~/ 100, assignmentExp);
    lesson.markCompleted();
    student.pet?.getHungry(lessonHunger);

    return student.level > oldLevel;
  }

    void _checkLessonAccess(Student student, Course course, Lesson lesson) {
    if (!student.courses.contains(course)) throw Exception('Student isn\'t enrolled in this course!');
    if (!course.lessons.contains(lesson)) throw Exception('Lesson isn\'t part of this course!');
    if (!isUnlocked(course, lesson)) throw Exception('Finish the previous lesson first!');
  }

  // helper
  bool isUnlocked(Course course, Lesson lesson) {
    int index = course.lessons.indexOf(lesson);
    if (index <= 0) {
      return true;
    }
    return course.lessons[index - 1].completed;
  }
}
