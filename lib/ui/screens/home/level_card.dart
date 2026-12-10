import 'package:flutter/material.dart';

import '../../../model/student/student.dart';
import '../../widgets/app_card.dart';
import '../../widgets/coin_badge.dart';
import '../../widgets/progress_bar.dart';

class LevelCard extends StatelessWidget {
  const LevelCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    int expInLevel = student.exp % Student.expPerLevel;

    return AppCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Level ${student.level}', style: Theme.of(context).textTheme.titleMedium),
              CoinBadge(coins: student.coins),
            ],
          ),
          const SizedBox(height: 8),
          ProgressBar(
            value: expInLevel,
            max: Student.expPerLevel,
            label: '${Student.expPerLevel - expInLevel} XP to Level ${student.level + 1}',
          ),
        ],
      ),
    );
  }
}