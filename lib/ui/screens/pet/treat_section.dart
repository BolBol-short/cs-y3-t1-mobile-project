import 'package:cs_y3_t1_mobile_project/model/market/treat.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/icon_button.dart';
import 'package:flutter/material.dart';

class TreatSection extends StatelessWidget {
  const TreatSection({
    super.key,
    required this.treat,
    required this.owned,
    required this.onPrevious,
    required this.onNext,
    required this.onBuy,
    required this.onFeed,
  });

  final Treat treat;
  final int owned;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onBuy;
  final VoidCallback onFeed;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: onPrevious,
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(treat.name),
                    Text('${treat.price} coins - you have $owned'),
                  ],
                ),
              ),
              IconButton(
                onPressed: onNext,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  RoundIconButton(icon: Icons.shopping_cart, onPressed: onBuy),
                  const Text('Buy'),
                ],
              ),
              Column(
                children: [
                  RoundIconButton(icon: Icons.restaurant, onPressed: onFeed),
                  const Text('Feed'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
