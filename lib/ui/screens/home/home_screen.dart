import 'package:flutter/material.dart';

import '../../../data/app_data.dart';
import '../../widgets/app_bar.dart';
import '../../widgets/app_bottom_navigation.dart';
import '../../widgets/coin_badge.dart';
import 'level_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.data});

  final AppData data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(title: 'Home', actions: [CoinBadge(coins: data.student.coins)]),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
        children: [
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
