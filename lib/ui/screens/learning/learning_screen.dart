import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/service/learning_service.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/learning/course_screen.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_dialog.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/learning/course_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bottom_navigation.dart';
import 'package:flutter/material.dart';

class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key, required this.data});

  final AppData data;

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  final LearningService _service = LearningService();

  void _enroll(Course course) {
    try {
      _service.enrollCourse(widget.data.student, course);
      setState(() {});
    } catch (e) {
      showErrorDialog(context, e);
    }
  }

  Future<void> _drop(Course course) async {
    bool? ok = await showDialog<bool>(
      context: context,
      builder: (context) => AppDialog(
        message: 'Drop ${course.name}?',
        buttons: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Drop'),
          ),
        ],
      ),
    );

    if (ok != true) return;

    try {
      _service.dropCourse(widget.data.student, course);
      setState(() {});
    } catch (e) {
      if (mounted) showErrorDialog(context, e);
    }
  }

  void _askToJoin() {
    showDialog<void>(
      context: context,
      builder: (context) => AppDialog(
        message: 'Join this course to start the lessons',
        buttons: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _openCourse(Course course) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CourseScreen(data: widget.data, course: course),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];

    children.add(const Text('My courses'));

    for (Course course in widget.data.student.courses) {
      children.add(
        CourseCard(
          course: course,
          buttonLabel: 'Drop',
          onButton: () => _drop(course),
          onTap: () => _openCourse(course),
        ),
      );
    }

    List<Course> others = [];
    for (Course course in widget.data.courses){
      if (!widget.data.student.courses.contains(course)) {
        others.add(course);
      }
    }

    if (others.isNotEmpty){
      children.add(const Text('Try something new'));
    }
    
    for (Course course in widget.data.courses) {
      if (!widget.data.student.courses.contains(course)) {
        children.add(
          CourseCard(
            course: course,
            buttonLabel: 'Enroll',
            onButton: () => _enroll(course),
            onTap: _askToJoin,
          ),
        );
      }
    }
    return Scaffold(
      appBar: const AppTopBar(title: 'Learning', showBack: false),
      body: ListView(padding: const EdgeInsets.all(16), children: children),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 1,
        onTap: (index) => openTab(context, index, widget.data),
      ),
    );
  }
}
