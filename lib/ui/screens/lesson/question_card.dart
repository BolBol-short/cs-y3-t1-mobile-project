import 'package:cs_y3_t1_mobile_project/model/course/question.dart';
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
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
    children.add(const SizedBox(height: 8));

    for (int i = 0; i < question.choices.length; i++) {
      IconData icon = Icons.radio_button_unchecked;
      if (picked == i) {
        icon = Icons.radio_button_checked;
      }

      VoidCallback? tap;
      if (picked == null) {
        tap = () => onPick(i);
      }

      children.add(
        ListTile(
          leading: Icon(icon),
          title: Text(question.choices[i]),
          onTap: tap,
        ),
      );
    }

    int? answer = picked;
    if (answer != null) {
      if (question.isCorrect(answer)) {
        children.add(Text('Well Done!', style: const TextStyle(color: Colors.green)));
      } else {
        String correct = question.choices[question.correctIndex];
        children.add(Text('Not quite. The answer is: $correct', style: const TextStyle(color: Colors.red)));
        children.add(Text('Hint: ${question.hint}'));
      }
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
