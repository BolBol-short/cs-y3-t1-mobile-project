import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.enabled = true,
    this.outlined = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool enabled;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    VoidCallback? action;
    if (enabled) {
      action = onPressed;
    }

    if (outlined) {
      return OutlinedButton(onPressed: action, child: Text(label));
    }
    return FilledButton(onPressed: action, child: Text(label));
  }
}