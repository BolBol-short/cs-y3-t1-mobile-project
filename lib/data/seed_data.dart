import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/model/course/question.dart';
import 'package:cs_y3_t1_mobile_project/model/market/market.dart';
import 'package:cs_y3_t1_mobile_project/model/market/treat.dart';
import 'package:cs_y3_t1_mobile_project/model/student/student.dart';

// Data for the application
Course buildLinearAlgebraCourse() {
  return Course(
    courseId: 1,
    courseName: 'Linear Algebra',
    lessons: [
      Lesson(
        lessonId: 1,
        lessonName: 'Vectors',
        theory: 'A vector is a list of numbers. Add vectors part by part.',
        sample: '(2, 1) + (1, 3) = (2 + 1, 1 + 3) = (3, 4)',
        questions: [
          Question(
            questionText: 'What is (1, 2) + (3, 4)?',
            choices: ['(4, 6)', '(3, 8)', '(2, 2)'],
            correctIndex: 0,
            hint: 'Add each part separately.',
          ),
          Question(
            questionText: 'What is 2 * (1, 3)?',
            choices: ['(2, 3)', '(2, 6)', '(3, 5)'],
            correctIndex: 1,
            hint: 'Multiply every part by 2.',
          ),
        ],
        rewardCoins: 20,
        rewardExp: 40,
      ),
      Lesson(
        lessonId: 2,
        lessonName: 'Matrices',
        theory: 'A matrix is a grid of numbers with rows and columns.',
        sample: '[[1, 2, 3], [4, 5, 6]] has 2 rows and 3 columns, so it is 2x3.',
        questions: [
          Question(
            questionText: 'How many rows does a 2x3 matrix have?',
            choices: ['2', '3', '6'],
            correctIndex: 0,
            hint: 'The first number is the rows.',
          ),
          Question(
            questionText: 'How many numbers does a 2x3 matrix hold?',
            choices: ['5', '6', '8'],
            correctIndex: 1,
            hint: 'Multiply rows by columns.',
          ),
        ],
        rewardCoins: 20,
        rewardExp: 40,
      ),
      Lesson(
        lessonId: 3,
        lessonName: 'Matrix Multiplication',
        theory: 'You can multiply A by B when A has as many columns as B has rows.',
        sample: '(2x3) times (3x2) works, and the result is 2x2.',
        questions: [
          Question(
            questionText: 'Can a 2x3 matrix multiply a 3x2 matrix?',
            choices: ['Yes', 'No'],
            correctIndex: 0,
            hint: 'Compare the inner numbers.',
          ),
          Question(
            questionText: 'What size is (2x3) times (3x4)?',
            choices: ['2x4', '3x3', '3x4'],
            correctIndex: 0,
            hint: 'Keep the outer numbers.',
          ),
        ],
        rewardCoins: 20,
        rewardExp: 40,
      ),
    ],
    comingSoon: true,
  );
}

Course buildDiscreteMathCourse() {
  return Course(
    courseId: 2,
    courseName: 'Discrete Math',
    lessons: [
      Lesson(
        lessonId: 4,
        lessonName: 'Sets',
        theory: 'A set is a group of different things. The union joins two sets, the intersection keeps what both share.',
        sample: '{1, 2} union {2, 3} = {1, 2, 3}, and {1, 2} intersection {2, 3} = {2}',
        questions: [
          Question(
            questionText: 'What is {1, 2} union {2, 4}?',
            choices: ['{2}', '{1, 2, 4}', '{1, 2, 2, 4}'],
            correctIndex: 1,
            hint: 'Join both sets, but write each number only once.',
          ),
          Question(
            questionText: 'What is {1, 2, 3} intersection {3, 4}?',
            choices: ['{3}', '{1, 2, 3, 4}', '{}'],
            correctIndex: 0,
            hint: 'Keep only the numbers that are in both sets.',
          ),
        ],
        rewardCoins: 20,
        rewardExp: 40,
      ),
      Lesson(
        lessonId: 5,
        lessonName: 'Logic',
        theory: 'A statement is true or false. "A and B" is true only when both are true. "A or B" is true when at least one is true.',
        sample: 'true and false = false, true or false = true',
        questions: [
          Question(
            questionText: 'What is true and false?',
            choices: ['true', 'false'],
            correctIndex: 1,
            hint: '"And" needs both sides to be true.',
          ),
          Question(
            questionText: 'What is false or true?',
            choices: ['true', 'false'],
            correctIndex: 0,
            hint: '"Or" needs only one side to be true.',
          ),
        ],
        rewardCoins: 20,
        rewardExp: 40,
      ),
    ],
    comingSoon: true,
  );
}

Treat buildTuna() => Treat(treatId: 1, treatName: 'Tuna', treatType: TreatType.food, price: 10, fullness: 20);

Treat buildMilk() => Treat(treatId: 2, treatName: 'Milk', treatType: TreatType.drink, price: 25, fullness: 50);

Market buildMarket() => Market(treats: [buildTuna(), buildMilk()]);

Student buildStudent() => Student(studentId: 1, studentName: 'Bolbol');