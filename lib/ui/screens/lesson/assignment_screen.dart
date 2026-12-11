import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/model/course/question.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/lesson/question_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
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
  late final List<int> _answers = List.filled(
    widget.lesson.questions.length,
    -1,
  );
  int _position = 0;
  int? _picked;

  void _pick(int choice) {
    setState(() {
      _picked = choice;
      _answers[_position] = choice;
    });
  }

  void _next() {
    bool isLast = _position == widget.lesson.questions.length - 1;
    if (isLast) {
      Navigator.pop(context);
      return;
    }

    setState(() {
      _position = _position + 1;
      _picked = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    int total = widget.lesson.questions.length;
    Question question = widget.lesson.questions[_position];

    String buttonLabel = 'Next';
    if (_position == total - 1) {
      buttonLabel = 'Finish';
    }

    return Scaffold(
      appBar: AppTopBar(title: widget.lesson.name),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Question ${_position + 1} of $total'),
          const SizedBox(height: 8,),
          QuestionCard(question: question, picked: _picked, onPick: _pick),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: AppButton(label: buttonLabel, onPressed: _next, enabled: _picked != null,),
      ),
    );
  }
}
