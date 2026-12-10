import 'package:flutter/material.dart';

import 'app_button.dart';

class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({super.key, required this.title, required this.child, required this.onDone});

  final String title;
  final Widget child;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min, // the sheet is only as tall as its content
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          child,
          const SizedBox(height: 12),
          AppButton(label: 'Done', onPressed: onDone),
        ],
      ),
    );
  }
}