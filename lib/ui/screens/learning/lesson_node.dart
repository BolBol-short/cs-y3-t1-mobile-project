import 'package:flutter/material.dart';

import '../../app_colors.dart';

class LessonNode extends StatelessWidget {
  const LessonNode({
    super.key,
    required this.title,
    required this.icon,
    this.current = false,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final bool current;
  final VoidCallback? onTap;

  static const double width = 160;

  @override
  Widget build(BuildContext context) {
    // done = sage, current = butter, locked or coming soon = slate
    Color fill = AppColors.sageLight;
    Color edge = AppColors.sageDark;
    if (current) {
      fill = AppColors.butterPale;
      edge = AppColors.butterDark;
    }
    if (onTap == null) {
      fill = AppColors.slateLight;
      edge = AppColors.indigoDark;
    }

    // fixed width, so the course path knows where the middle of the node is
    return SizedBox(
      width: LessonNode.width,
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            customBorder: const StadiumBorder(),
            child: Container(
              width: 60,
              height: 50,
              decoration: clayBox(fill, edge, radius: 45),
              child: Icon(icon, color: AppColors.indigoDark),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2, // a long name must not push out of its row
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
