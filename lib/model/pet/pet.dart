enum PetStatus{ happy, full, sad }

class Pet{
  final int petId;
  final String petName;
  PetStatus petStatus = PetStatus.happy;

  Pet({
    required this.petId, 
    required this.petName
  });
}