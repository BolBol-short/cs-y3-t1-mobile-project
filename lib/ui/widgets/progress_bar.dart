import 'package:flutter/material.dart';

import '../app_colors.dart';

class ProgressBar extends StatelessWidget {
  const ProgressBar({
    super.key,
    required this.value,
    required this.max,
    this.label,
    this.unit = '',
    this.color = AppColors.coral,
    this.track = AppColors.coralLight,
  });

  final int value;
  final int max;
  final String? label; // no label = only the bar
  final String unit; // written after the numbers, like ' XP'
  final Color color;
  final Color track;

  @override
  Widget build(BuildContext context) {
    double fraction = 0;
    if (max > 0) {
      fraction = value / max;
    }
    if (fraction > 1) {
      fraction = 1;
    }

    BoxDecoration bar(Color fill) => BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(width: 1.5),
        );

    // the track, with the filled part on top of it
    Widget line = Container(
      height: 10,
      decoration: bar(track),
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: fraction,
        child: Container(decoration: bar(color)),
      ),
    );

    String? text = label;
    if (text == null) {
      return line;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            Text('$value / $max$unit', style: const TextStyle(fontSize: 14)),
          ],
        ),
        const SizedBox(height: 6),
        line,
      ],
    );
  }
}
