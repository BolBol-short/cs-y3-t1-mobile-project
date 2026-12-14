import '../../data/app_data.dart';
import '../screens/home/home_screen.dart';
import '../screens/learning/learning_screen.dart';
import '../screens/pet/pet_screen.dart';
import 'package:flutter/material.dart';

import '../app_colors.dart';

int _lastTab = 0;

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    int fromTab = _lastTab;
    _lastTab = currentIndex;

    Widget box = FractionallySizedBox(
      widthFactor: 1 / 3,
      child: Container(
        alignment: Alignment.topCenter,
        padding: const EdgeInsets.only(top: 9),
        child: Container(
          width: 90,
          height: 45,
          decoration: clayBox(AppColors.sage, AppColors.sageDark, radius: 45),
        ),
      ),
    );

    return Container(
      color: AppColors.indigo,
      // 20 on each side puts the 3 tabs where they are in Figma
      padding: const EdgeInsets.symmetric(horizontal: 20),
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
          NavigationBarTheme(
            data: NavigationBarThemeData(
              // the tab on the sage box is cream, the others are slate
              iconTheme: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const IconThemeData(color: AppColors.cream);
                }
                return const IconThemeData(color: AppColors.slateLight);
              }),
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const TextStyle(color: AppColors.cream, fontSize: 12);
                }
                return const TextStyle(color: AppColors.slateLight, fontSize: 12);
              }),
            ),
            child: NavigationBar(
              height: 64,
              labelPadding: EdgeInsets.zero, // label right under the icon
              selectedIndex: currentIndex,
              onDestinationSelected: onTap,
              backgroundColor: Colors.transparent, // show the box behind the icons
              indicatorColor: Colors.transparent, // hide the built-in box
              elevation: 0,
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home_outlined), label: 'home'),
                NavigationDestination(icon: Icon(Icons.book_outlined), label: 'learning'),
                NavigationDestination(icon: Icon(Icons.pets), label: 'pet'),
              ],
            ),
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