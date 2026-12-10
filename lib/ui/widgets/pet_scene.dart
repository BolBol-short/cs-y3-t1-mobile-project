import 'package:flutter/material.dart';

import '../../model/pet/pet.dart';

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
      Positioned.fill(
        child: Container(
          color: Colors.grey.shade200,
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.all(8),
          child: Text(widget.scenery.name),
        ),
      ),
      ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: 1.08).animate(_controller),
        child: const Icon(Icons.pets, size: 96),
      ),
    ];

    Pet? pet = widget.pet;
    if (pet != null) {
      children.add(Positioned(top: 16, child: Chip(label: Text(pet.name))));
    }

    return SizedBox(
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: children,
      ),
    );
  }
}