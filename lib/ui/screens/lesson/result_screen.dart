import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.lessonName,
    required this.coins,
    required this.exp,
    required this.leveledUp,
    required this.level,
  });

  final String lessonName;
  final int coins;
  final int exp;
  final bool leveledUp;
  final int level;

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];
    children.add(
      Text(
        lessonName,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
      ),
    );
    children.add(const SizedBox(height: 29));
    children.add(
      AppCard(
        color: AppColors.butter,
        edge: AppColors.butterDark,
        child: Text(
          '+$coins coins\n+$exp XP',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ),
    );

    if (leveledUp) {
      children.add(const SizedBox(height: 20));
      children.add(
        AppCard(
          color: AppColors.sageLight,
          edge: AppColors.sageDark,
          child: Column(
            children: [
              const Text('Level Up!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('You are now Level: $level', style: const TextStyle(fontSize: 15)),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: const AppTopBar(
        title: 'Great Job! Lesson Done!',
        showBack: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 31, 20, 20),
        children: children,
      ),
      bottomNavigationBar: BottomButton(
        center: true,
        child: AppButton(
          label: 'Done',
          icon: Icons.check,
          color: AppColors.butter,
          edge: AppColors.butterDark,
          onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
