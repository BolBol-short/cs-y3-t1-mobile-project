import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/service/learning_service.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/lesson/assignment_screen.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_dialog.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
import 'package:flutter/material.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({
    super.key,
    required this.data,
    required this.course,
    required this.lesson,
  });

  final AppData data;
  final Course course;
  final Lesson lesson;

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final LearningService _service = LearningService();
  final ScrollController _scroll = ScrollController();
  bool _reachEnd = false;

  void _openAssignment() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AssignmentScreen(
          data: widget.data,
          course: widget.course,
          lesson: widget.lesson,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_checkEnd);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkEnd());
  }

  void _checkEnd() {
    if (_reachEnd) {
      return;
    }
    if (!_scroll.hasClients) {
      return;
    }
    if (_scroll.position.pixels < _scroll.position.maxScrollExtent) {
      return;
    }

    int expBefore = widget.data.student.exp;
    bool leveledUp;
    try {
      leveledUp = _service.readTheory(
        widget.data.student,
        widget.course,
        widget.lesson,
      );
    } catch (e) {
      showErrorDialog(context, e);
      return;
    }

    setState(() {
      _reachEnd = true;
    });

    int gained = widget.data.student.exp - expBefore;
    if (gained > 0) {
      String text = '+$gained XP';
      if (leveledUp) {
        text = '+$gained XP, Level Up!';
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(title: widget.lesson.name),
      body: ListView(
        controller: _scroll,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        children: [
          const Text('Theory', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(widget.lesson.theory, style: const TextStyle(fontSize: 15)),
          const SizedBox(height: 24),
          const Text('Sample', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          // the sample sits in a white box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(width: 1.5),
            ),
            child: Text(widget.lesson.sample, style: const TextStyle(fontSize: 15)),
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min, // only as tall as the hint and the button
        children: [
          if (!_reachEnd)
            const Text('Keep reading to unlock Next', style: TextStyle(fontSize: 13, color: AppColors.indigo)),
          BottomButton(
            child: AppButton(
              label: 'Next',
              icon: Icons.chevron_right,
              enabled: _reachEnd,
              onPressed: _openAssignment,
            ),
          ),
        ],
      ),
    );
  }
}
