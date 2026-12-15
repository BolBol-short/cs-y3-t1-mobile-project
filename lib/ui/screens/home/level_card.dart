import 'package:flutter/material.dart';

import '../../../model/student/student.dart';
import '../../app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/progress_bar.dart';

// The butter card on Home: picture, name and the level bar.
class LevelCard extends StatelessWidget {
  const LevelCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    int expInLevel = student.exp % Student.expPerLevel;

    return AppCard(
      color: AppColors.butter,
      edge: AppColors.butterDark,
      padding: const EdgeInsets.fromLTRB(19, 35, 22, 41),
      child: Column(
        children: [
          Row(
            children: [
              // the profile picture: a white circle with a coral edge
              Container(
                width: 100,
                height: 100,
                decoration: clayBox(Colors.white, AppColors.coral, radius: 50),
                child: const Icon(Icons.person_rounded, size: 64, color: AppColors.indigo,),
              ),
              const SizedBox(width: 41),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(student.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text('Student', style: TextStyle(fontSize: 14, color: AppColors.indigo)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.only(left: 7),
            child: ProgressBar(
              value: expInLevel,
              max: Student.expPerLevel,
              label: 'Level ${student.level}',
              unit: ' XP',
            ),
          ),
        ],
      ),
    );
  }
}
