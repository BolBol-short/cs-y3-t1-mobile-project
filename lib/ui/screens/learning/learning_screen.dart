import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/service/learning_service.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/learning/course_screen.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_dialog.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/learning/course_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bottom_navigation.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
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
        detail: 'Your progress is kept. You can enroll again later.',
        buttons: [
          AppButton(
            label: 'Cancel',
            onPressed: () => Navigator.pop(context, false),
            color: AppColors.cream,
            edge: AppColors.indigo,
          ),
          AppButton(
            label: 'Drop',
            icon: Icons.remove,
            onPressed: () => Navigator.pop(context, true),
            color: AppColors.coralLight,
            edge: AppColors.coralDark,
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
          AppButton(
            label: 'OK',
            onPressed: () => Navigator.pop(context),
            color: AppColors.butter,
            edge: AppColors.butterDark,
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

    children.add(const _Title('My courses'));

    for (Course course in widget.data.student.courses) {
      children.add(
        CourseCard(
          course: course,
          buttonLabel: 'Drop',
          onButton: () => _drop(course),
          onTap: () => _openCourse(course),
        ),
      );
      children.add(const SizedBox(height: 13));
    }

    List<Course> others = [];
    for (Course course in widget.data.courses){
      if (!widget.data.student.courses.contains(course)) {
        others.add(course);
      }
    }

    if (others.isNotEmpty){
      children.add(const _Title('Try something new'));
    }
    
    for (Course course in others) {
      children.add(
        CourseCard(
          course: course,
          buttonLabel: 'Enroll',
          onButton: () => _enroll(course),
          onTap: _askToJoin,
          joined: false,
        ),
      );
      children.add(const SizedBox(height: 13));
    }
    return Scaffold(
      appBar: const AppTopBar(title: 'Learning', showBack: false),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 13, 20, 20), children: children),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 1,
        onTap: (index) => openTab(context, index, widget.data),
      ),
    );
  }
}

// "My courses" and "Try something new"
class _Title extends StatelessWidget {
  const _Title(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Text(text, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
    );
  }
}
