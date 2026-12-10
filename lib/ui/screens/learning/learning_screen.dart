import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/service/learning_service.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_dialog.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/learning/course_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bottom_navigation.dart';
import 'package:flutter/material.dart';

class LearningScreen extends StatefulWidget {
  const LearningScreen({
    super.key,
    required this.data,
  });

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

  void _drop(Course course){
    try {
      _service.dropCourse(widget.data.student, course);
      setState(() {});
    } catch (e) {
      showErrorDialog(context, e);
    }
  }

  void _askToJoin() {
    showDialog<void>(
      context: context,
      builder: (context) => AppDialog(
        message: 'Join this course to start the lessons',
        buttons: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];

    children.add(const Text('My courses'));

    for (Course course in widget.data.student.courses) {
      children.add(CourseCard(
        course: course,
        buttonLabel: 'Drop',
        onButton: () => _drop(course),
        onTap: () {}, // opens CourseScreen later
      ));
    }

    children.add(const Text('Try something new'));
    for (Course course in widget.data.courses) {
      if (!widget.data.student.courses.contains(course)) {
      children.add(CourseCard(
        course: course, 
        buttonLabel: 'Enroll', 
        onButton: () => _enroll(course),
         onTap: _askToJoin,
        ));
      }
    }
    return Scaffold(
      appBar: const AppTopBar(title: 'Learning', showBack: false,),
      body: ListView(
        padding:  const EdgeInsets.all(16),
        children: children,
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 1, 
        onTap: (index) => openTab(context, index, widget.data),
      ),
    );
  }
}