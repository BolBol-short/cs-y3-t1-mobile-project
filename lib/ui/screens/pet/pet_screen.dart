import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/model/pet/pet.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/pet/adopt_pet_screen.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bottom_navigation.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/pet_scene.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/progress_bar.dart';
import 'package:flutter/material.dart';

class PetScreen extends StatefulWidget {
  const PetScreen({
    super.key,
    required this.data,
  });

  final AppData data;

  @override
  State<PetScreen> createState() => _PetScreenState();
}

class _PetScreenState extends State<PetScreen> {

  Future<void> _openAdopt() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AdoptPetScreen(data: widget.data)),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Pet? pet = widget.data.student.pet;

    Widget body;
    if (pet == null) {
      body = Column(
        children: [
          const Text('You have no cat'),
          AppButton(label: 'Adopt', onPressed: _openAdopt),
        ],
      );
    } else {
      body = ListView(
        padding: const EdgeInsets.all(16), 
        children: [
          PetScene(pet: pet, scenery: pet.scenery),
          ProgressBar(value: pet.fullness, max: Pet.maxFullness, label: 'Fullness'),
        ],
      );
    }

    return Scaffold(
      appBar: const AppTopBar(title: 'Pet', showBack: false,),
      body: body,
      bottomNavigationBar: AppBottomNavigation(currentIndex: 2, onTap: (index) => openTab(context, index, widget.data)),
    );
  }
}