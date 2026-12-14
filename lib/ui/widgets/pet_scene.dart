import 'package:flutter/material.dart';

import '../../model/pet/pet.dart';
import '../app_colors.dart';

class PetScene extends StatefulWidget {
  const PetScene({super.key, required this.pet, required this.scenery});

  final Pet? pet;
  final PetScenery scenery;

  @override
  State<PetScene> createState() => _PetSceneState();
}

class _PetSceneState extends State<PetScene> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [
      // the scenery (your drawing goes here later)
      Positioned.fill(
        child: Container(
          decoration: clayBox(AppColors.mint, AppColors.indigo),
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.all(16),
          child: Text(
            'Scenery: ${widget.scenery.name}',
            style: const TextStyle(fontSize: 13, color: AppColors.slate),
          ),
        ),
      ),
      // the cat stands on the floor line, 24 above the bottom
      Positioned(
        bottom: 24,
        child: ScaleTransition(
          scale: Tween<double>(begin: 1.0, end: 1.08).animate(_controller),
          alignment: Alignment.bottomCenter, // grow from the feet
          child: const SizedBox(
            width: 110,
            height: 120,
            child: Icon(Icons.pets, size: 96, color: AppColors.indigo),
          ),
        ),
      ),
    ];

    Pet? pet = widget.pet;
    if (pet != null) {
      // the name tag floats just above the cat
      children.add(
        Positioned(
          bottom: 24 + 120 + 9,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: clayBox(AppColors.cream, AppColors.indigo, radius: 90, depth: 2),
            child: Text(pet.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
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
          child: Stack(
            alignment: Alignment.center,
            children: children,
          ),
        ),
      ),
    );
  }
}
