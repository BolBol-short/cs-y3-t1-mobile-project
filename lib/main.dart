import 'package:flutter/material.dart';
import 'ui/widgets/coin_badge.dart';

void main(){
  runApp(
    MaterialApp(
      home: Scaffold(
        body: ListView(
          children: const [CoinBadge(coins: 120)],
        ),
      ),
    ),
  );
}