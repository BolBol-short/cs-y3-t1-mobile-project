import 'package:flutter/material.dart';

import '../app_colors.dart';

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color = AppColors.cream,
    this.edge = AppColors.indigo,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color color;
  final Color edge;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: clayBox(color, edge, radius: 24),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: AppColors.indigoDark),
      ),
    );
  }
}
