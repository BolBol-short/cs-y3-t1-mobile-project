import 'package:flutter/material.dart';

class CoinBadge extends StatelessWidget {
  const CoinBadge({super.key, required this.coins});

  final int coins;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$coins'),
        const Icon(Icons.circle, color: Colors.yellow,),
      ],
    );
  }
}