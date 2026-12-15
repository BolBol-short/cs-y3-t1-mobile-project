import 'package:flutter/material.dart';

import '../../model/pet/pet.dart';
import '../app_colors.dart';

class PetScene extends StatelessWidget {
  const PetScene({super.key, required this.pet, required this.scenery});

  final Pet? pet;
  final PetScenery scenery;

  @override
  Widget build(BuildContext context) {
    Pet? pet = this.pet;
    String status = pet?.petStatus.name ?? 'happy';
    List<Widget> children = [
      // the scenery (your drawing goes here later)
      Positioned.fill(
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: clayBox(AppColors.mint, AppColors.indigo),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.indigo),
          ),
          child: Image.asset(
            'assets/scenery/${scenery.name}.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
      // the cat stands on the floor line, 24 above the bottom
      Positioned(
        bottom: 24,
        child: SizedBox(
          width: 160,
          height: 130,
          child: Image.asset(
            'assets/pets/cat_$status.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    ];

    if (pet != null) {
      // the name tag floats just above the cat
      children.add(
        Positioned(
          bottom: 24 + 130 + 9,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: clayBox(
              AppColors.cream,
              AppColors.indigo,
              radius: 90,
              depth: 2,
            ),
            child: Text(
              pet.name,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      );
    }

    // same shape as the drawings (360 x 320), but never wider than 300,
    // so it stays small on big screens too
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: AspectRatio(
          aspectRatio: 360 / 320,
          child: Stack(alignment: Alignment.center, children: children),
        ),
      ),
    );
  }
}
