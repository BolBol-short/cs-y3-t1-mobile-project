import 'package:cs_y3_t1_mobile_project/model/course/question.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_card.dart';
import 'package:flutter/material.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.question,
    this.picked,
    required this.onPick,
  });

  final Question question;
  final int? picked;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];

    children.add(
      Text(
        question.questionText,
        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
      ),
    );
    children.add(const SizedBox(height: 20));

    for (int i = 0; i < question.choices.length; i++) {
      IconData icon = Icons.radio_button_unchecked;
      if (picked == i) {
        icon = Icons.radio_button_checked;
      }

      VoidCallback? tap;
      if (picked == null) {
        tap = () => onPick(i);
      }

      // the picked answer turns sage when right, coral when wrong
      Color fill = AppColors.cream;
      Color edge = AppColors.indigo;
      if (picked == i && question.isCorrect(i)) {
        fill = AppColors.sagePale;
        edge = AppColors.sageDark;
      } else if (picked == i) {
        fill = AppColors.coralLight;
        edge = AppColors.coralDark;
      }

      children.add(
        Container(
          height: 54,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: clayBox(fill, edge),
          alignment: Alignment.center,
          // ListTile needs its own Material to paint on top of the colour
          child: Material(
            type: MaterialType.transparency,
            child: ListTile(
              leading: Icon(icon, color: AppColors.indigoDark),
              minLeadingWidth: 24,
              horizontalTitleGap: 12,
              title: Text(question.choices[i], style: const TextStyle(fontSize: 16)),
              onTap: tap,
            ),
          ),
        ),
      );
    }

    // the feedback card: butter before you pick, then sage or coral
    children.add(const SizedBox(height: 10));
    List<Widget> feedback = [const Text('Pick an answer', style: TextStyle(fontSize: 15))];
    Color fill = AppColors.butterPale;
    Color edge = AppColors.butterDark;
    int? answer = picked;
    if (answer != null && question.isCorrect(answer)) {
      fill = AppColors.sagePale;
      edge = AppColors.sageDark;
      feedback = [const Text('Well Done!', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))];
    } else if (answer != null) {
      fill = AppColors.coralLight;
      edge = AppColors.coralDark;
      String correct = question.choices[question.correctIndex];
      feedback = [
        Text('Not quite. The answer is: $correct', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text('Hint: ${question.hint}', style: const TextStyle(fontSize: 15)),
      ];
    }
    children.add(
      AppCard(
        color: fill,
        edge: edge,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: feedback),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}
