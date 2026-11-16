import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/model/course/question.dart';
import 'package:cs_y3_t1_mobile_project/model/market/market.dart';
import 'package:cs_y3_t1_mobile_project/model/market/treat.dart';

// Fresh objects for every test, so no test can change another test's data.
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
  );
}

Treat buildCookie() => Treat(treatId: 1, treatName: 'Cookie', treatType: TreatType.food, price: 10, fullness: 20);

Treat buildMilk() => Treat(treatId: 2, treatName: 'Milk', treatType: TreatType.drink, price: 25, fullness: 50);

Market buildMarket() => Market(treats: [buildCookie(), buildMilk()]);
