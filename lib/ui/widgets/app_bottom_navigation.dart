import '../../data/app_data.dart';
import '../screens/home/home_screen.dart';
import '../screens/learning/learning_screen.dart';
import '../screens/pet/pet_screen.dart';
import 'package:flutter/material.dart';

int _lastTab = 0;

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    int fromTab = _lastTab;
    _lastTab = currentIndex;

    ColorScheme colors = Theme.of(context).colorScheme;

    Widget box = FractionallySizedBox(
      widthFactor: 1 / 3,
      child: Container(
        alignment: Alignment.topCenter,
        padding: const EdgeInsets.only(top: 12),
        child: Container(
          width: 64,
          height: 32,
          decoration: BoxDecoration(
            color: colors.secondaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );

    return Container(
      color: colors.surfaceContainer,
      child: Stack(
        children: [
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: fromTab.toDouble(), end: currentIndex.toDouble()),
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              // tab 0, 1, 2 is x = -1 (left), 0 (middle), 1 (right)
              builder: (context, value, child) {
                return Align(alignment: Alignment(value - 1, -1), child: child);
              },
              child: box,
            ),
          ),
          NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: onTap,
            backgroundColor: Colors.transparent, // show the box behind the icons
            indicatorColor: Colors.transparent, // hide the built-in box
            elevation: 0,
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.book_outlined), label: 'Learning'),
              NavigationDestination(icon: Icon(Icons.pets), label: 'Pet'),
            ],
          ),
        ],
      ),
    );
  }
}

void openTab(BuildContext context, int index, AppData data) {
  Widget screen;
  if (index == 0) {
    screen = HomeScreen(data: data);
  } else if (index == 1) {
    screen = LearningScreen(data: data);
  } else {
    screen = PetScreen(data: data);
  }

  Navigator.pushAndRemoveUntil(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    ),
    (route) => false,
  );
}