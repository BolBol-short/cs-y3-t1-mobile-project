import 'dart:convert';

import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  const new({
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
    double fraction = max <= 0 ? 0 : (value / max).clamp(0, 1);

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