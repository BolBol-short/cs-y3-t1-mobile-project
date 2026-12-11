import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = Theme.of(context).colorScheme;
    Color circleColor = colors.primary;
    if (onTap == null) {
      circleColor = Colors.grey;
    }

    List<Widget> children = [];
    if (current) {
      children.add(Chip(label: const Text('Start')));
    }
    children.add(
      InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: CircleAvatar(
          backgroundColor: circleColor,
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
    children.add(Text(title));
    return Column(children: children);
  }
}
