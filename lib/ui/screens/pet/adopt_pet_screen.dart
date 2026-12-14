import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/service/pet_service.dart';
import 'package:cs_y3_t1_mobile_project/model/pet/pet.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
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
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
        children: [
          const Text('Name', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(
            maxLength: PetService.maxNameLength,
            controller: _nameController,
            style: const TextStyle(fontSize: 16),
            decoration: InputDecoration(
              hintText: 'Cat name',
              hintStyle: const TextStyle(color: AppColors.slateLight),
              filled: true,
              fillColor: AppColors.cream,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              // the same edge when you type and when you don't
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(color: AppColors.indigo),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(color: AppColors.indigo, width: 2),
              ),
              counterStyle: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomButton(
        center: true,
        child: AppButton(label: buttonLabel, icon: Icons.add, onPressed: _adopt),
      ),
    );
  }
}
