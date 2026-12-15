import 'package:cs_y3_t1_mobile_project/model/market/treat.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_card.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/icon_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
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
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Treats',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              RoundIconButton(icon: Icons.chevron_left, onPressed: onPrevious),
              const SizedBox(width: 20),
              // a round spot for the treat picture
              Container(
                width: 48,
                height: 48,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.butterPale,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.butterDark),
                ),
                child: Image.asset(
                  'assets/treats/${treat.name.toLowerCase()}.png',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      treat.name,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${treat.price} coins - you have $owned',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.indigo,
                      ),
                    ),
                  ],
                ),
              ),
              RoundIconButton(icon: Icons.chevron_right, onPressed: onNext),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _Action(
                label: 'Buy',
                button: RoundIconButton(
                  icon: Icons.shopping_cart_outlined,
                  onPressed: onBuy,
                  color: AppColors.butter,
                  edge: AppColors.butterDark,
                ),
              ),
              const SizedBox(width: 54),
              _Action(
                label: 'Feed',
                button: RoundIconButton(
                  icon: Icons.restaurant,
                  onPressed: onFeed,
                  color: AppColors.sageLight,
                  edge: AppColors.sageDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// A round button with its name under it.
class _Action extends StatelessWidget {
  const _Action({required this.label, required this.button});

  final String label;
  final Widget button;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        button,
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
