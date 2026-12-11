import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/learning/lesson_node.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/lesson/lesson_screen.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bottom_navigation.dart';
import 'package:cs_y3_t1_mobile_project/service/learning_service.dart';
import 'package:flutter/material.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key, required this.data, required this.course});

  final AppData data;
  final Course course;

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  final LearningService _service = LearningService();
  Future<void> _openLesson(Lesson lesson) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LessonScreen(
          data: widget.data,
          course: widget.course,
          lesson: lesson,
        ),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Lesson? current;
    for (Lesson lesson in widget.course.lessons) {
      if (!lesson.completed) {
        current = lesson;
        break;
      }
    }

    List<Widget> path = [];

    int row = 0;
    for (Lesson lesson in widget.course.lessons) {
      IconData icon = Icons.lock;
      if (lesson.completed) {
        icon = Icons.check;
      } else if (lesson == current) {
        icon = Icons.play_arrow;
      }
      double x = -0.5;
      if (row % 2 == 1) {
        x = 0.5;
      }
      // a locked lesson has no onTap, so LessonNode draws it grey
      VoidCallback? tap;
      if (_service.isUnlocked(widget.course, lesson)) {
        tap = () => _openLesson(lesson);
      }

      path.add(
        Align(
          alignment: Alignment(x, 0),
          child: LessonNode(
            title: lesson.name,
            icon: icon,
            current: lesson == current,
            onTap: tap,
          ),
        ),
      );
      path.add(const SizedBox(height: 16));
      row = row + 1;
    }

    if (widget.course.comingSoon) {
      double x = -0.5;
      if (row % 2 == 1) {
        x = 0.5;
      }
      path.add(
        Align(
          alignment: Alignment(x, 0),
          child: const LessonNode(
            title: 'Coming soon',
            icon: Icons.hourglass_empty,
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppTopBar(title: widget.course.name),
      body: ListView(padding: const EdgeInsets.all(16), children: path),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 1,
        onTap: (index) => openTab(context, index, widget.data),
      ),
    );
  }
}
