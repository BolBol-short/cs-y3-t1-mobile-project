import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/progress_bar.dart';
import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
    super.key,
    required this.course,
    required this.buttonLabel,
    required this.onButton,
    required this.onTap,
  });

  final Course course;
  final String buttonLabel;
  final VoidCallback onButton;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // count the finished lessons
    int done = 0;
    for (Lesson lesson in course.lessons) {
      if (lesson.completed) {
        done = done + 1;
      }
    }
    int total = course.lessons.length;

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(course.name, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ProgressBar(value: done, max: total, label: '$total lessons'),
          const SizedBox(height: 8),
          AppButton(label: buttonLabel, onPressed: onButton, outlined: true),
        ],
      ),
    );
  }
}