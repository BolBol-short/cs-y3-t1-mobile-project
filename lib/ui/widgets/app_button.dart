import 'package:flutter/material.dart';

import '../app_colors.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.enabled = true,
    this.icon,
    this.color = AppColors.sageLight,
    this.edge = AppColors.sageDark,
  });

  final String label;
  final VoidCallback onPressed;
  final bool enabled;
  final IconData? icon;
  final Color color;
  final Color edge;

  @override
  Widget build(BuildContext context) {
    // a button that is off is slate, whatever colour it asked for
    Color fill = color;
    Color border = edge;
    Color ink = AppColors.indigoDark;
    VoidCallback? action;
    if (enabled) {
      action = onPressed;
    } else {
      fill = AppColors.slateLight;
      border = AppColors.slate;
      ink = AppColors.indigo;
    }

    List<Widget> row = [];
    double left = 12;
    if (icon != null) {
      row.add(Icon(icon, size: 24, color: ink));
      row.add(const SizedBox(width: 3));
      left = 7;
    }
    row.add(Text(label, style: TextStyle(color: ink, fontSize: 15)));

    return Semantics(
      button: true,
      enabled: enabled,
      child: Container(
        height: 33,
        decoration: clayBox(fill, border, radius: 90),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: action,
            borderRadius: BorderRadius.circular(90),
            child: Padding(
              padding: EdgeInsets.only(left: left, right: 12),
              child: Row(mainAxisSize: MainAxisSize.min, children: row),
            ),
          ),
        ),
      ),
    );
  }
}

// The one button at the bottom of Lesson, Assignment, Result and Adopt.
// It sits 46 above the phone's own bottom bar, on the right (or in the middle).
class BottomButton extends StatelessWidget {
  const BottomButton({super.key, required this.child, this.center = false});

  final Widget child;
  final bool center;

  @override
  Widget build(BuildContext context) {
    MainAxisAlignment where = MainAxisAlignment.end;
    if (center) {
      where = MainAxisAlignment.center;
    }
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 46),
        // a Row is only as tall as the button; Align would fill the screen
        child: Row(mainAxisAlignment: where, children: [child]),
      ),
    );
  }
}
