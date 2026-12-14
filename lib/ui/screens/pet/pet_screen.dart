import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
import 'package:cs_y3_t1_mobile_project/model/market/treat.dart';
import 'package:cs_y3_t1_mobile_project/model/pet/pet.dart';
import 'package:cs_y3_t1_mobile_project/model/student/student.dart';
import 'package:cs_y3_t1_mobile_project/service/pet_service.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/pet/adopt_pet_screen.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/pet/treat_section.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bottom_navigation.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_button.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_dialog.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/coin_badge.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/pet_scene.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/progress_bar.dart';
import 'package:cs_y3_t1_mobile_project/ui/widgets/app_bottom_sheet.dart';
import 'package:flutter/material.dart';

class PetScreen extends StatefulWidget {
  const PetScreen({super.key, required this.data});

  final AppData data;

  @override
  State<PetScreen> createState() => _PetScreenState();
}

class _PetScreenState extends State<PetScreen> {
  final PetService _service = PetService();
  int _treatIndex = 0; // which treat the selector shows: 0 = tuna, 1 = milk

  Treat _currentTreat() {
    return widget.data.market.treats[_treatIndex];
  }

  void _nextTreat() {
    setState(() {
      _treatIndex = _treatIndex + 1;
      if (_treatIndex == widget.data.market.treats.length) {
        _treatIndex = 0; // after the last treat, go back to the first
      }
    });
  }

  void _previousTreat() {
    setState(() {
      _treatIndex = _treatIndex - 1;
      if (_treatIndex < 0) {
        _treatIndex =
            widget.data.market.treats.length -
            1; // before the first, go to the last
      }
    });
  }

  void _buy() {
    try {
      _service.buyTreat(
        widget.data.student,
        widget.data.market,
        _currentTreat(),
        1,
      );
      setState(() {});
    } catch (e) {
      showErrorDialog(context, e);
    }
  }

  void _feed() {
    Student student = widget.data.student;
    bool bowlWasFull = student.bowl != null;

    try {
      if (!bowlWasFull) {
        _service.putInBowl(student, _currentTreat());
      }
      _service.feedPet(student);
    } catch (e) {
      if (bowlWasFull) {
        showErrorDialog(
          context,
          'The bowl is full. ${student.pet!.name} is not hungry yet.',
        );
      } else {
        showErrorDialog(context, e);
      }
    }
    setState(() {}); // coins, treats, bowl or fullness may have changed
  }

  Future<void> _openAdopt() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdoptPetScreen(data: widget.data),
      ),
    );
    setState(() {});
  }

  void _changeScenery(PetScenery scenery) {
    try {
      _service.changeScenery(widget.data.student, scenery);
      setState(() {});
    } catch (e) {
      showErrorDialog(context, e);
    }
  }

  void _chooseScenery() {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        List<Widget> choices = [];
        for (PetScenery scenery in PetScenery.values) {
          choices.add(
            ListTile(
              title: Text(scenery.name),
              onTap: () {
                _changeScenery(scenery);
                Navigator.pop(sheetContext);
              },
            ),
          );
        }
        return AppBottomSheet(
          title: 'Choose Scenery',
          child: Column(children: choices),
          onDone: () => Navigator.pop(sheetContext),
        );
      },
    );
  }

  Future<void> _openChange() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdoptPetScreen(data: widget.data, changing: true),
      ),
    );
    setState(() {});
  }

  Future<void> _release() async {
    Pet? pet = widget.data.student.pet;
    if (pet == null) return;

    bool? ok = await showDialog<bool>(
      context: context,
      builder: (context) => AppDialog(
        message: 'Release ${pet.name}?',
        buttons: [
          AppButton(
            label: 'Cancel',
            onPressed: () => Navigator.pop(context, false),
            color: AppColors.cream,
            edge: AppColors.indigo,
          ),
          AppButton(
            label: 'Release',
            onPressed: () => Navigator.pop(context, true),
            color: AppColors.coralLight,
            edge: AppColors.coralDark,
          ),
        ],
      ),
    );
    if (ok != true) return;

    try {
      _service.releasePet(widget.data.student);
    } catch (e) {
      if (mounted) showErrorDialog(context, e);
    }
    setState(() {});
  }

  void _onMenu(String choice) {
    if (choice == 'change') {
      _openChange();
    } else if (choice == 'release') {
      _release();
    }
  }

  @override
  Widget build(BuildContext context) {
    Pet? pet = widget.data.student.pet;

    Widget body;
    if (pet == null) {
      body = Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have no cat'),
            const SizedBox(height: 16),
            AppButton(label: 'Adopt', icon: Icons.add, onPressed: _openAdopt),
          ],
        ),
      );
    } else {
      body = ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        children: [
          PetScene(pet: pet, scenery: pet.scenery),
          const SizedBox(height: 15),
          ProgressBar(
            value: pet.fullness,
            max: Pet.maxFullness,
            label: 'Fullness',
            color: AppColors.sage,
            track: AppColors.sagePale,
          ),
          const SizedBox(height: 21),
          TreatSection(
            treat: _currentTreat(),
            owned: widget.data.student.treatCount(_currentTreat()),
            onPrevious: _previousTreat,
            onNext: _nextTreat,
            onBuy: _buy,
            onFeed: _feed,
          ),
        ],
      );
    }

    // the coins, like on Home, so you know what you can buy
    List<Widget> actions = [CoinBadge(coins: widget.data.student.coins)];
    if (pet != null) {
      actions.add(
        IconButton(
          onPressed: _chooseScenery,
          icon: const Icon(Icons.landscape_outlined),
        ),
      );
      actions.add(
        PopupMenuButton<String>(
          onSelected: _onMenu,
          icon: const Icon(Icons.more_horiz),
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'change', child: Text('Change pet')),
            PopupMenuItem(value: 'release', child: Text('Release')),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppTopBar(title: 'Pet', showBack: false, actions: actions),
      body: body,
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 2,
        onTap: (index) => openTab(context, index, widget.data),
      ),
    );
  }
}
