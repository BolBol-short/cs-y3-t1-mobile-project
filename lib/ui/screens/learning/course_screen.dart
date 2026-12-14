import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/course/course.dart';
import 'package:cs_y3_t1_mobile_project/model/course/lesson.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/learning/lesson_node.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/lesson/lesson_screen.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/service/learning_service.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
import 'package:flutter/material.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key, required this.data, required this.course});

  final AppData data;
  final Course course;

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  final LearningService _service = LearningService();
  Future<void> _openLesson(Lesson lesson) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LessonScreen(
          data: widget.data,
          course: widget.course,
          lesson: lesson,
        ),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Lesson? current;
    for (Lesson lesson in widget.course.lessons) {
      if (!lesson.completed) {
        current = lesson;
        break;
      }
    }

    // 1. one node for each lesson, plus "Coming soon"
    List<Widget> nodes = [];
    for (Lesson lesson in widget.course.lessons) {
      IconData icon = Icons.lock_outline;
      if (lesson.completed) {
        icon = Icons.check;
      } else if (lesson == current) {
        icon = Icons.circle_outlined;
      }
      // a locked lesson has no onTap, so LessonNode draws it grey
      VoidCallback? tap;
      if (_service.isUnlocked(widget.course, lesson)) {
        tap = () => _openLesson(lesson);
      }
      nodes.add(LessonNode(title: lesson.name, icon: icon, current: lesson == current, onTap: tap));
    }
    if (widget.course.comingSoon) {
      nodes.add(const LessonNode(title: 'Coming soon', icon: Icons.hourglass_empty));
    }

    // 2. one row per node: right, left, right, ... with a wavy line to the next row
    List<Widget> path = [];
    for (int i = 0; i < nodes.length; i++) {
      bool right = i % 2 == 0;
      double x = -_PathPainter.side;
      if (right) {
        x = _PathPainter.side;
      }
      List<Widget> layers = [];
      if (i < nodes.length - 1) {
        layers.add(Positioned.fill(child: CustomPaint(painter: _PathPainter(right: right))));
      }
      layers.add(Align(alignment: Alignment(x, -1), child: nodes[i]));
      path.add(
        SizedBox(
          height: _PathPainter.rowHeight,
          // Clip.none: the line may go below this row, into the next one
          child: Stack(clipBehavior: Clip.none, children: layers),
        ),
      );
    }
    return Scaffold(
      backgroundColor: AppColors.slate,
      appBar: AppTopBar(title: widget.course.name),
      body: ListView(padding: const EdgeInsets.only(top: 65, bottom: 40), children: path),
    );
  }
}

// Draws the wavy line from one lesson node to the next one.
class _PathPainter extends CustomPainter {
  _PathPainter({required this.right});

  final bool right; // is this row's node on the right?

  static const double rowHeight = 109;
  static const double side = 0.9; // how far left or right a node sits (Align x)

  // Align puts the node's left edge at (x + 1) / 2 of the free space.
  double _middle(double width, double x) {
    return (x + 1) / 2 * (width - LessonNode.width) + LessonNode.width / 2;
  }

  @override
  void paint(Canvas canvas, Size size) {
    double here = _middle(size.width, right ? side : -side);
    double next = _middle(size.width, right ? -side : side);
    double towardNext = right ? -1 : 1; // -1 = go left, 1 = go right

    // from the side of this node (half of 60 = 30) to the side of the next node
    Offset start = Offset(here + towardNext * 30, 25);
    Offset end = Offset(next - towardNext * 30, rowHeight + 25);

    Path line = Path();
    line.moveTo(start.dx, start.dy);
    line.cubicTo(
      start.dx + towardNext * 70, start.dy, // pull out of this node sideways
      end.dx - towardNext * 70, end.dy, // and come into the next node sideways
      end.dx, end.dy,
    );

    Paint pen = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawPath(line, pen);
  }

  @override
  bool shouldRepaint(_PathPainter oldDelegate) => oldDelegate.right != right;
}
