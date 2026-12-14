import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/model/course/question.dart';
import 'package:cs_y3_t1_mobile_project/model/student/student.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/lesson/question_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/lesson/result_screen.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/service/learning_service.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_dialog.dart';
import 'package:flutter/material.dart';

class AssignmentScreen extends StatefulWidget {
  const AssignmentScreen({
    super.key,
    required this.data,
    required this.course,
    required this.lesson,
  });

  final AppData data;
  final Course course;
  final Lesson lesson;

  @override
  State<AssignmentScreen> createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen> {
  final LearningService _service = LearningService();
  late final List<int> _answers = List.filled(
    widget.lesson.questions.length,
    -1,
  );
  List<int> _queue = [];
  int _position = 0;
  int? _picked;
  bool _redo = false;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < widget.lesson.questions.length; i++) {
      _queue.add(i);
    }
  }

  void _pick(int choice) {
    setState(() {
      _picked = choice;
      _answers[_queue[_position]] = choice;
    });
  }

  void _next() {
    bool isLast = _position == _queue.length - 1;
    if (!isLast) {
      setState(() {
        _position = _position + 1;
        _picked = null;
      });
      return;
    }

    List<int> wrong = _service.wrongAnswers(widget.lesson, _answers);
    if (wrong.isEmpty){
      _finish();
      return;
    }

    setState(() {
      _queue = wrong;
      _position = 0;
      _picked = null;
      _redo = true;
    });
  }

  void _finish() {
    Student student = widget.data.student;
    int coinsBefore = student.coins;
    int expBefore = student.exp;

    bool leveledUp;
    try {
      leveledUp = _service.completeLesson(student, widget.course, widget.lesson, _answers, redone: _redo);
    } catch (e) {
      showErrorDialog(context, e);
      return;
    }

    int coinsEarned = student.coins - coinsBefore;
    int expEarned = student.exp - expBefore;

    Navigator.pushReplacement(
      context, 
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          lessonName: widget.lesson.name, 
          coins: coinsEarned, 
          exp: expEarned, 
          leveledUp: leveledUp, 
          level: student.level,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Question question = widget.lesson.questions[_queue[_position]];

    String title = 'Question ${_position + 1} of ${_queue.length}';
    if (_redo){
      title = 'Redo the wrong ones: ${_position + 1} of ${_queue.length}';
    }

    String buttonLabel = 'Next';
    if (_position == _queue.length - 1) {
      buttonLabel = 'Finish';
    }

    return Scaffold(
      appBar: AppTopBar(title: widget.lesson.name),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        children: [
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 7),
          QuestionCard(question: question, picked: _picked, onPick: _pick),
        ],
      ),
      bottomNavigationBar: BottomButton(
        child: AppButton(
          label: buttonLabel,
          icon: Icons.chevron_right,
          onPressed: _next,
          enabled: _picked != null,
        ),
      ),
    );
  }
}
