import 'package:flutter/material.dart';

import '../app_colors.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.actions = const [],
  });

  final String title;
  final bool showBack;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    // a small chevron, only when there is a screen to go back to
    Widget? back;
    if (showBack && Navigator.canPop(context)) {
      back = IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.chevron_left),
        tooltip: 'Back',
      );
    }
    double spacing = 20;
    if (back != null) {
      spacing = 0;
    }

    return AppBar(
      title: Text(title),
      leading: back,
      leadingWidth: 45,
      titleSpacing: spacing,
      automaticallyImplyLeading: false,
      actions: actions,
      actionsPadding: const EdgeInsets.only(right: 8),
      // the dark line under the bar, like the clay shadow
      shape: const Border(bottom: BorderSide(color: AppColors.indigoDark, width: 3)),
    );
  }
}
