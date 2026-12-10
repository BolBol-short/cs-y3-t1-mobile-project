import 'package:cs_y3_t1_mobile_project/ui/widgets/progress_bar.dart';
import 'package:flutter/material.dart';
import 'ui/widgets/coin_badge.dart';

void main(){
  runApp(
    MaterialApp(
      home: Scaffold(
        body: ListView(
          children: [
            CoinBadge(coins: 120),
            ProgressBar(value: 70, max: 100, label: 'XP'),
            ProgressBar(value: 120, max: 100, label: 'Fullness')
          ],
        ),
      ),
    ),
  );
}