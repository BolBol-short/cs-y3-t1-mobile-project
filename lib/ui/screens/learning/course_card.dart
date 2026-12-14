import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/progress_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
    super.key,
    required this.course,
    required this.buttonLabel,
    required this.onButton,
    required this.onTap,
    this.joined = true,
  });

  final Course course;
  final String buttonLabel;
  final VoidCallback onButton;
  final VoidCallback onTap;
  final bool joined;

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

    // my courses are butter and coral, the others slate and indigo with a sage Enroll
    Color color = AppColors.butter;
    Color edge = AppColors.butterDark;
    Color tile = AppColors.coralLight;
    Color tileEdge = AppColors.coralDark;
    Color detail = AppColors.indigo;
    Color bar = AppColors.coral;
    Color barTrack = AppColors.coralLight;
    Widget button = AppButton(
      label: buttonLabel,
      onPressed: onButton,
      icon: Icons.remove,
      color: AppColors.coralLight,
      edge: AppColors.coralDark,
    );
    if (!joined) {
      color = AppColors.slate;
      edge = AppColors.indigoDark;
      tile = AppColors.slateLight;
      tileEdge = AppColors.indigo;
      detail = AppColors.indigoDark;
      bar = AppColors.indigo;
      barTrack = AppColors.slateLight;
      button = AppButton(label: buttonLabel, onPressed: onButton, icon: Icons.add);
    }

    return AppCard(
      onTap: onTap,
      color: color,
      edge: edge,
      padding: const EdgeInsets.fromLTRB(13, 12, 14, 16),
      child: Column(
        children: [
          Row(
            children: [
              // the small book tile
              Container(
                width: 56,
                height: 56,
                decoration: clayBox(tile, tileEdge, radius: 8, depth: 2),
                child: const Icon(Icons.book_outlined, color: AppColors.indigoDark),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(course.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    Text('$total lessons · $done done', style: TextStyle(fontSize: 14, color: detail)),
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(child: ProgressBar(value: done, max: total, color: bar, track: barTrack)),
              const SizedBox(width: 23),
              button,
            ],
          ),
        ],
      ),
    );
  }
}
