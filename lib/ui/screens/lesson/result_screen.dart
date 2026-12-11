import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_card.dart';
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
      Text(lessonName, style: Theme.of(context).textTheme.titleLarge),
    );
    children.add(const SizedBox(height: 16));
    children.add(
      AppCard(
        child: Column(children: [Text('+$coins coins'), Text('+$exp XP')]),
      ),
    );

    if (leveledUp) {
      children.add(const SizedBox(height: 16));
      children.add(AppCard(child: Text('Level Up! You are now Level: $level')));
    }
    return Scaffold(
      appBar: const AppTopBar(
        title: 'Great Job! Lesson Done!',
        showBack: false,
      ),
      body: ListView(children: children),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: AppButton(
          label: 'Done',
          onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
