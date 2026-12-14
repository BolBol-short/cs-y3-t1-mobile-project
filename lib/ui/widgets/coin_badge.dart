import 'package:flutter/material.dart';

import '../app_colors.dart';

class CoinBadge extends StatelessWidget {
  const CoinBadge({super.key, required this.coins});

  final int coins;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$coins', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(width: 4),
          const Icon(Icons.circle, color: AppColors.butter, size: 20),
        ],
      ),
    );
  }
}
