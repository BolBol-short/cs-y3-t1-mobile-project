import 'package:flutter_test/flutter_test.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/model/student/student.dart';
import 'package:cs_y3_t1_mobile_project/service/learning_service.dart';

import 'seed_data.dart';

// Correct answers for the Vectors lesson.
const List<int> vectorsAnswers = [0, 1];

// A student who enrolled in the course and read the Vectors theory.
Student readyStudent(LearningService service, Course course, {int exp = 0}) {
  Student student = Student(studentId: 1, studentName: 'Dara', exp: exp);
  service.enrollCourse(student, course);
  service.readTheory(student, course, course.lessons[0]);
  return student;
}

void main() {
  test('enrollCourse adds a new course to the student', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Course course = buildLinearAlgebraCourse();

    service.enrollCourse(student, course);

    expect(student.courses, [course]);
  });

  test('enrollCourse throws when the student is already enrolled', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Course course = buildLinearAlgebraCourse();
    service.enrollCourse(student, course);

    expect(() => service.enrollCourse(student, course), throwsException);
    expect(student.courses.length, 1);
  });

  test('dropCourse removes the course from the student', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Course course = buildLinearAlgebraCourse();
    service.enrollCourse(student, course);

    service.dropCourse(student, course);

    expect(student.courses, isEmpty);
  });

  test('dropCourse throws when the student is not enrolled', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Course course = buildLinearAlgebraCourse();

    expect(() => service.dropCourse(student, course), throwsException);
  });

  test('readTheory marks the theory as read without completing the lesson', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Course course = buildLinearAlgebraCourse();
    Lesson vectors = course.lessons[0];
    service.enrollCourse(student, course);

    service.readTheory(student, course, vectors);

    expect(vectors.theoryRead, isTrue);
    expect(vectors.completed, isFalse);
  });

  test('readTheory throws when the student is not enrolled', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Course course = buildLinearAlgebraCourse();

    expect(() => service.readTheory(student, course, course.lessons[0]), throwsException);
    expect(course.lessons[0].theoryRead, isFalse);
  });

  test('readTheory throws when the lesson belongs to another course', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Course course = buildLinearAlgebraCourse();
    Lesson otherLesson = buildLinearAlgebraCourse().lessons[0];
    service.enrollCourse(student, course);

    expect(() => service.readTheory(student, course, otherLesson), throwsException);
  });

  test('checkAnswer returns true for the correct choice', () {
    LearningService service = LearningService();
    Lesson vectors = buildLinearAlgebraCourse().lessons[0];

    expect(service.checkAnswer(vectors.questions[0], 0), isTrue);
  });

  test('checkAnswer returns false for a wrong choice', () {
    LearningService service = LearningService();
    Lesson vectors = buildLinearAlgebraCourse().lessons[0];

    expect(service.checkAnswer(vectors.questions[0], 1), isFalse);
  });

  test('checkAnswer throws when the choice index is one past the last choice', () {
    LearningService service = LearningService();
    Lesson vectors = buildLinearAlgebraCourse().lessons[0];
    int outOfRange = vectors.questions[0].choices.length;

    expect(() => service.checkAnswer(vectors.questions[0], outOfRange), throwsException);
  });

  test('checkAnswer throws for a negative choice index', () {
    LearningService service = LearningService();
    Lesson vectors = buildLinearAlgebraCourse().lessons[0];

    expect(() => service.checkAnswer(vectors.questions[0], -1), throwsException);
  });

  test('wrongAnswers returns an empty list when every answer is correct', () {
    LearningService service = LearningService();
    Lesson vectors = buildLinearAlgebraCourse().lessons[0];

    expect(service.wrongAnswers(vectors, vectorsAnswers), isEmpty);
  });

  test('wrongAnswers returns the indexes of the wrong questions', () {
    LearningService service = LearningService();
    Lesson vectors = buildLinearAlgebraCourse().lessons[0];

    expect(service.wrongAnswers(vectors, [0, 0]), [1]);
    expect(service.wrongAnswers(vectors, [1, 0]), [0, 1]);
  });

  test('wrongAnswers throws when a question is not answered', () {
    LearningService service = LearningService();
    Lesson vectors = buildLinearAlgebraCourse().lessons[0];

    expect(() => service.wrongAnswers(vectors, [0]), throwsException);
  });

  test('completeLesson first completion gives the full reward and records progress', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Lesson vectors = course.lessons[0];
    Student student = readyStudent(service, course);

    service.completeLesson(student, course, vectors, vectorsAnswers);

    expect(student.coins, 20);
    expect(student.exp, 40);
    expect(vectors.timesCompleted, 1);
  });

  test('completeLesson replay gives the reduced reward', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Lesson vectors = course.lessons[0];
    Student student = readyStudent(service, course);

    service.completeLesson(student, course, vectors, vectorsAnswers);
    service.completeLesson(student, course, vectors, vectorsAnswers);

    expect(student.coins, 20 + 5);
    expect(student.exp, 40 + 10);
    expect(vectors.timesCompleted, 2);
  });

  test('completeLesson passes after redoing the wrong answers at the end', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Lesson vectors = course.lessons[0];
    Student student = readyStudent(service, course);
    List<int> answers = [0, 0];
    for (int i in service.wrongAnswers(vectors, answers)) {
      answers[i] = vectors.questions[i].correctIndex;
    }

    service.completeLesson(student, course, vectors, answers);

    expect(vectors.completed, isTrue);
  });

  test('completeLesson throws when the theory has not been read', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Lesson matrices = course.lessons[1];
    Student student = readyStudent(service, course);

    expect(() => service.completeLesson(student, course, matrices, [0, 1]), throwsException);
    expect(student.coins, 0);
  });

  test('completeLesson throws when the student is not enrolled', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Course course = buildLinearAlgebraCourse();

    expect(() => service.completeLesson(student, course, course.lessons[0], vectorsAnswers), throwsException);
  });

  test('completeLesson throws when the lesson belongs to another course', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Lesson otherLesson = buildLinearAlgebraCourse().lessons[0];
    Student student = readyStudent(service, course);

    expect(() => service.completeLesson(student, course, otherLesson, vectorsAnswers), throwsException);
  });

  test('completeLesson throws on a wrong answer and adds nothing', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Lesson vectors = course.lessons[0];
    Student student = readyStudent(service, course);

    expect(() => service.completeLesson(student, course, vectors, [0, 0]), throwsException);
    expect(student.coins, 0);
    expect(student.exp, 0);
    expect(vectors.completed, isFalse);
  });

  test('completeLesson throws when a question is not answered', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Student student = readyStudent(service, course);

    expect(() => service.completeLesson(student, course, course.lessons[0], [0]), throwsException);
  });

  test('completeLesson levels up when exp lands exactly on the threshold', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Student student = readyStudent(service, course, exp: Student.expPerLevel - 40);

    bool leveledUp = service.completeLesson(student, course, course.lessons[0], vectorsAnswers);

    expect(leveledUp, isTrue);
    expect(student.level, 2);
  });

  test('completeLesson does not level up one point below the threshold', () {
    LearningService service = LearningService();
    Course course = buildLinearAlgebraCourse();
    Student student = readyStudent(service, course, exp: Student.expPerLevel - 41);

    bool leveledUp = service.completeLesson(student, course, course.lessons[0], vectorsAnswers);

    expect(leveledUp, isFalse);
    expect(student.level, 1);
  });

  test('setReminder creates a reminder that is on', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    service.setReminder(student, 20, 30);

    expect(student.reminder!.hour, 20);
    expect(student.reminder!.minute, 30);
    expect(student.reminder!.enabled, isTrue);
  });

  test('setReminder accepts the earliest and latest times of the day', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    service.setReminder(student, 0, 0);
    expect(student.reminder!.hour, 0);

    service.setReminder(student, 23, 59);
    expect(student.reminder!.minute, 59);
  });

  test('setReminder throws when the hour is 24', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    expect(() => service.setReminder(student, 24, 0), throwsException);
    expect(student.reminder, isNull);
  });

  test('setReminder throws when the minute is negative', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    expect(() => service.setReminder(student, 8, -1), throwsException);
    expect(student.reminder, isNull);
  });

  test('setReminder again replaces the time and turns it back on', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.setReminder(student, 8, 0);
    service.turnOffReminder(student);

    service.setReminder(student, 21, 15);

    expect(student.reminder!.hour, 21);
    expect(student.reminder!.enabled, isTrue);
  });

  test('turnOffReminder turns the reminder off', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.setReminder(student, 20, 30);

    service.turnOffReminder(student);

    expect(student.reminder!.enabled, isFalse);
  });

  test('turnOffReminder throws when there is no reminder', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    expect(() => service.turnOffReminder(student), throwsException);
  });

  test('turnOffReminder throws when the reminder is already off', () {
    LearningService service = LearningService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.setReminder(student, 20, 30);
    service.turnOffReminder(student);

    expect(() => service.turnOffReminder(student), throwsException);
  });
}
