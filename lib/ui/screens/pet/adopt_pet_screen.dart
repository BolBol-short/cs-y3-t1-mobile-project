import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/service/pet_service.dart';
import 'package:cs_y3_t1_mobile_project/model/pet/pet.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_dialog.dart';
import 'package:flutter/material.dart';

class AdoptPetScreen extends StatefulWidget {
  const AdoptPetScreen({super.key, required this.data});

  final AppData data;

  @override
  State<AdoptPetScreen> createState() => _AdoptPetScreenState();
}

class _AdoptPetScreenState extends State<AdoptPetScreen> {
  final PetService _service = PetService();
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _adopt() {
    try {
      Pet pet = widget.data.newPet(_nameController.text);
      _service.adoptPet(widget.data.student, pet);
      Navigator.pop(context); // back to PetScreen
    } catch (e) {
      showErrorDialog(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(title: 'Adopt a cat'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Cat name'),
            ),
            const SizedBox(height: 16,),
            AppButton(label: 'Adopt', onPressed: _adopt),
          ],
        ),
      ),
    );
  }
}
