import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/service/pet_service.dart';
import 'package:cs_y3_t1_mobile_project/model/pet/pet.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_dialog.dart';
import 'package:flutter/material.dart';

class AdoptPetScreen extends StatefulWidget {
  const AdoptPetScreen({super.key, required this.data, this.changing = false});

  final AppData data;
  final bool changing;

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
      if (widget.changing) {
        _service.changePet(widget.data.student, pet);
      } else {
        _service.adoptPet(widget.data.student, pet);
      }
      Navigator.pop(context);
    } catch (e) {
      showErrorDialog(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    String title = 'Adopt a cat';
    String buttonLabel = 'Adopt';
    if (widget.changing) {
      title = 'Change your cat';
      buttonLabel = 'Change';
    }

    return Scaffold(
      appBar: AppTopBar(title: title),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              maxLength: PetService.maxNameLength,
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Cat name'),
            ),
            const SizedBox(height: 16),
            AppButton(label: buttonLabel, onPressed: _adopt),
          ],
        ),
      ),
    );
  }
}
