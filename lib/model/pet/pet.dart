enum PetStatus{ happy, full, sad }

class Pet{
  final int _petId;
  final String petName;
  PetStatus petStatus = PetStatus.happy;

  Pet({
    required this._petId, 
    required this.petName
  });

  int get id => _petId;
  String get name => petName;
}