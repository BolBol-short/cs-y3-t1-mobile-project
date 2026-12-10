import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  const ProgressBar({
    super.key, 
    required this.value, 
    required this.max,
    required this.label,
  });
  
  final int value;
  final int max;
  final String label;

  @override
  Widget build(BuildContext context) {
    // the bar needs a number from 0 to 1
    double fraction = 0;
    if (max > 0) {
      fraction = value / max;
    }

    // a value above max stays a full bar
    if (fraction > 1) {
      fraction = 1;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text('$value / $max'),
          ],
        ),
        const SizedBox(height: 4,),
        LinearProgressIndicator(value: fraction),
      ],
    );
  }
}