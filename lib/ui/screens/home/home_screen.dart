import 'package:flutter/material.dart';

import '../../../data/app_data.dart';
import '../../widgets/app_bar.dart';
import '../../widgets/app_bottom_navigation.dart';
import 'level_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.data});

  final AppData data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(title: 'Home'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ProfileSection(name: data.student.name),
          const SizedBox(height: 16),
          LevelCard(student: data.student),
        ],
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 0,
        onTap: (index) => openTab(context, index, data),
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  const _ProfileSection({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
        const SizedBox(height: 8),
        Text(name, style: Theme.of(context).textTheme.headlineSmall),
        const Text('Student'),
      ],
    );
  }
}