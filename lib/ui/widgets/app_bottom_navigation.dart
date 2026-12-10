import 'package:flutter/material.dart';

import '../../data/app_data.dart';
import '../screens/home/home_screen.dart';
import '../screens/learning/learning_screen.dart';
import '../screens/pet/pet_screen.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.book_outlined), label: 'Learning'),
        NavigationDestination(icon: Icon(Icons.pets), label: 'Pet'),
      ],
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
    MaterialPageRoute(builder: (context) => screen),
    (route) => false,
  );
}