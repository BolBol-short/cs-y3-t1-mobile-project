enum PetStatus { happy, full, sad }
enum PetScenery { garden, forest, desert }

class Pet {
  static const int maxFullness = 100;
  static const int happyFullness = 50;

  final int _petId;
  final String petName;
  int _fullness;
  PetScenery _scenery = PetScenery.garden;

  Pet({
    required this._petId,
    required this.petName,
    int fullness = happyFullness,
  }) : _fullness = fullness.clamp(0, maxFullness);

  // getter
  int get id => _petId;
  String get name => petName;
  int get fullness => _fullness;
  bool get isFull => _fullness >= maxFullness;
  PetScenery get scenery => _scenery;

  PetStatus get petStatus {
    if (isFull) return PetStatus.full;
    if (_fullness >= happyFullness) return PetStatus.happy;
    return PetStatus.sad;
  }

  // A pet that just ate is never sad (US-2: the pet is happy after a treat).
  void eat(int amount) {
    _fullness = (_fullness + amount).clamp(happyFullness, maxFullness);
  }

  void getHungry(int amount) {
    _fullness = (_fullness - amount).clamp(0, maxFullness);
  }

  void changeScenery(PetScenery scene) => _scenery = scene;
}
