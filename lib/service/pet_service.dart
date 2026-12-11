import '../model/market/market.dart';
import '../model/market/treat.dart';
import '../model/pet/pet.dart';
import '../model/student/student.dart';

class PetService {
  // maximum length of cat name
  static const int maxNameLength = 20;
  void adoptPet(Student student, Pet pet) {
    if (student.pet != null) throw Exception('Student already has a pet!');
    if (pet.name.trim().isEmpty) throw Exception('Pet needs a name!');
    if (pet.name.trim().length > maxNameLength) throw Exception('Maximum pet name is $maxNameLength characters long');
    
    student.assignPet(pet);
  }

  void changePet(Student student, Pet newPet) {
    Pet? oldPet = student.pet;
    if (oldPet == null) throw Exception('Student doesn\'t have a pet!');
    if (oldPet == newPet) throw Exception('Student already has this pet!');
    if (newPet.name.trim().isEmpty) throw Exception('Pet needs a name!');
    if (newPet.name.trim().length > maxNameLength) throw Exception('Maximum pet name is $maxNameLength characters long');
    
    student.assignPet(newPet);
  }

  void changeScenery(Student student, PetScenery scenery){
    Pet? pet = student.pet;
    if (pet == null) throw Exception("Student doesn't have a pet");
  
    pet.changeScenery(scenery);
  }

  void releasePet(Student student) {
    if (student.pet == null) throw Exception('Student doesn\'t have a pet!');

    student.removePet();
  }

  void buyTreat(Student student, Market market, Treat treat, int quantity) {
    if (!market.sells(treat)) throw Exception('Market doesn\'t sell this treat!');
    if (quantity <= 0) throw Exception('Quantity must be at least 1!');

    int cost = treat.price * quantity;
    if (cost > student.coins) throw Exception('Not enough coins!');

    student.spendCoins(cost);
    student.addTreats(treat, quantity);
  }

  void putInBowl(Student student, Treat treat) {
    if (student.pet == null) throw Exception('Student doesn\'t have a pet!');
    if (student.treatCount(treat) == 0) throw Exception('Student doesn\'t own this treat!');
    if (student.bowl != null) throw Exception('Bowl already has a treat!');

    student.removeTreat(treat);
    student.fillBowl(treat);
  }

  void feedPet(Student student) {
    Pet? pet = student.pet;
    Treat? treat = student.bowl;
    if (pet == null) throw Exception('Student doesn\'t have a pet!');
    if (treat == null) throw Exception('Bowl is empty!');
    if (pet.isFull) throw Exception('Pet is already full!');

    pet.eat(treat.fullness);
    student.emptyBowl();
  }
}
