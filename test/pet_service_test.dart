import 'package:flutter_test/flutter_test.dart';
import 'package:cs_y3_t1_mobile_project/model/market/market.dart';
import 'package:cs_y3_t1_mobile_project/model/market/treat.dart';
import 'package:cs_y3_t1_mobile_project/model/pet/pet.dart';
import 'package:cs_y3_t1_mobile_project/model/student/student.dart';
import 'package:cs_y3_t1_mobile_project/service/pet_service.dart';

import 'package:cs_y3_t1_mobile_project/data/seed_data.dart';

// A student with a pet and one tuna in the inventory.
Student studentWithPetAndTuna(PetService service, Treat tuna) {
  Student student = Student(studentId: 1, studentName: 'Dara');
  service.adoptPet(student, Pet(petId: 1, petName: 'Mochi'));
  student.addTreats(tuna, 1);
  return student;
}

// A student whose pet has the given fullness and a tuna waiting in the bowl.
Student studentWithTunaInBowl(PetService service, Treat tuna, int fullness) {
  Student student = Student(studentId: 1, studentName: 'Dara');
  service.adoptPet(student, Pet(petId: 1, petName: 'Mochi', fullness: fullness));
  student.addTreats(tuna, 1);
  service.putInBowl(student, tuna);
  return student;
}

void main() {
  test('adoptPet gives the student a pet', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Pet cat = Pet(petId: 1, petName: 'Mochi');

    service.adoptPet(student, cat);

    expect(student.pet, cat);
  });

  test('adoptPet throws when the student already has a pet', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.adoptPet(student, Pet(petId: 1, petName: 'Mochi'));

    expect(() => service.adoptPet(student, Pet(petId: 2, petName: 'Tofu')), throwsException);
    expect(student.pet!.name, 'Mochi');
  });

  test('adoptPet throws when the pet name is blank', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    expect(() => service.adoptPet(student, Pet(petId: 1, petName: '   ')), throwsException);
    expect(student.pet, isNull);
  });

  test('changePet swaps the old pet for the new one', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.adoptPet(student, Pet(petId: 1, petName: 'Mochi'));
    Pet tofu = Pet(petId: 2, petName: 'Tofu');

    service.changePet(student, tofu);

    expect(student.pet, tofu);
  });

  test('changePet throws when the student has no pet yet', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    expect(() => service.changePet(student, Pet(petId: 2, petName: 'Tofu')), throwsException);
  });

  test('changePet throws when the new pet is the current pet', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    Pet cat = Pet(petId: 1, petName: 'Mochi');
    service.adoptPet(student, cat);

    expect(() => service.changePet(student, cat), throwsException);
  });

  test('changePet throws when the new pet name is blank', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.adoptPet(student, Pet(petId: 1, petName: 'Mochi'));

    expect(() => service.changePet(student, Pet(petId: 2, petName: '')), throwsException);
    expect(student.pet!.name, 'Mochi');
  });

  test('releasePet removes the pet from the student', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.adoptPet(student, Pet(petId: 1, petName: 'Mochi'));

    service.releasePet(student);

    expect(student.pet, isNull);
  });

  test('releasePet throws when the student has no pet', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    expect(() => service.releasePet(student), throwsException);
  });

  test('putInBowl moves one treat from the inventory into the bowl', () {
    PetService service = PetService();
    Treat tuna = buildTuna();
    Student student = studentWithPetAndTuna(service, tuna);

    service.putInBowl(student, tuna);

    expect(student.bowl, tuna);
    expect(student.treatCount(tuna), 0);
  });

  test('putInBowl throws when the bowl already has a treat', () {
    PetService service = PetService();
    Treat tuna = buildTuna();
    Student student = studentWithPetAndTuna(service, tuna);
    student.addTreats(tuna, 1);
    service.putInBowl(student, tuna);

    expect(() => service.putInBowl(student, tuna), throwsException);
    expect(student.treatCount(tuna), 1);
  });

  test('putInBowl throws when the student does not own the treat', () {
    PetService service = PetService();
    Student student = studentWithPetAndTuna(service, buildTuna());

    expect(() => service.putInBowl(student, buildMilk()), throwsException);
    expect(student.bowl, isNull);
  });

  test('putInBowl throws when the student has no pet', () {
    PetService service = PetService();
    Treat tuna = buildTuna();
    Student student = studentWithPetAndTuna(service, tuna);
    service.releasePet(student);

    expect(() => service.putInBowl(student, tuna), throwsException);
    expect(student.treatCount(tuna), 1);
  });

  test('feedPet makes the pet eat the treat in the bowl', () {
    PetService service = PetService();
    Student student = studentWithTunaInBowl(service, buildTuna(), 60);

    service.feedPet(student);

    expect(student.pet!.fullness, 80);
    expect(student.bowl, isNull);
  });

  test('feedPet throws when the bowl is empty', () {
    PetService service = PetService();
    Student student = studentWithTunaInBowl(service, buildTuna(), 60);
    service.feedPet(student);

    expect(() => service.feedPet(student), throwsException);
    expect(student.pet!.fullness, 80);
  });

  test('feedPet throws when the pet is full and the treat stays in the bowl', () {
    PetService service = PetService();
    Treat tuna = buildTuna();
    Student student = studentWithTunaInBowl(service, tuna, Pet.maxFullness);

    expect(() => service.feedPet(student), throwsException);
    expect(student.bowl, tuna);
  });

  test('feedPet throws when the student has no pet', () {
    PetService service = PetService();
    Student student = studentWithTunaInBowl(service, buildTuna(), 60);
    service.releasePet(student);

    expect(() => service.feedPet(student), throwsException);
  });

  test('feedPet makes a sad pet happy', () {
    PetService service = PetService();
    Student student = studentWithTunaInBowl(service, buildTuna(), 0);
    expect(student.pet!.petStatus, PetStatus.sad);

    service.feedPet(student);

    expect(student.pet!.petStatus, PetStatus.happy);
  });

  test('feedPet caps fullness at the maximum', () {
    PetService service = PetService();
    Student student = studentWithTunaInBowl(service, buildTuna(), Pet.maxFullness - 10);

    service.feedPet(student);

    expect(student.pet!.fullness, Pet.maxFullness);
    expect(student.pet!.petStatus, PetStatus.full);
  });

  test('buyTreat takes coins and adds treats', () {
    PetService service = PetService();
    Market market = buildMarket();
    Treat tuna = market.treats[0];
    Student student = Student(studentId: 1, studentName: 'Dara', coins: 50);

    service.buyTreat(student, market, tuna, 2);

    expect(student.coins, 30);
    expect(student.treatCount(tuna), 2);
  });

  test('buyTreat spending exactly all coins leaves zero', () {
    PetService service = PetService();
    Market market = buildMarket();
    Treat milk = market.treats[1];
    Student student = Student(studentId: 1, studentName: 'Dara', coins: 50);

    service.buyTreat(student, market, milk, 2);

    expect(student.coins, 0);
    expect(student.treatCount(milk), 2);
  });

  test('buyTreat throws when one coin short and changes nothing', () {
    PetService service = PetService();
    Market market = buildMarket();
    Treat milk = market.treats[1];
    Student student = Student(studentId: 1, studentName: 'Dara', coins: milk.price - 1);

    expect(() => service.buyTreat(student, market, milk, 1), throwsException);
    expect(student.coins, milk.price - 1);
    expect(student.treatCount(milk), 0);
  });

  test('buyTreat throws when quantity is zero', () {
    PetService service = PetService();
    Market market = buildMarket();
    Student student = Student(studentId: 1, studentName: 'Dara', coins: 50);

    expect(() => service.buyTreat(student, market, market.treats[0], 0), throwsException);
    expect(student.coins, 50);
  });

  test('buyTreat throws when the market does not sell the treat', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara', coins: 50);
    Treat cake = Treat(treatId: 9, treatName: 'Cake', treatType: TreatType.food, price: 5, fullness: 10);

    expect(() => service.buyTreat(student, buildMarket(), cake, 1), throwsException);
    expect(student.coins, 50);
  });

  test('changeScenery changes the scenery of the pet', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.adoptPet(student, Pet(petId: 1, petName: 'Mimi'));

    service.changeScenery(student, PetScenery.desert);

    expect(student.pet!.scenery, PetScenery.desert);
  });

  test('changeScenery throws when the student has no pet', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    expect(() => service.changeScenery(student, PetScenery.desert), throwsException);
  });

  test('adoptPet accepts a name of exactly 20 letters', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    service.adoptPet(student, Pet(petId: 1, petName: 'A' * 20));
    expect(student.pet, isNotNull);
  });

  test('adoptPet throws when the pet name is longer than 20 letters', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');

    expect(() => service.adoptPet(student, Pet(petId: 1, petName: 'A' * 21)), throwsException);
    expect(student.pet, isNull);
  });

  test('changePet throws when the new name is longer than 20 letters', () {
    PetService service = PetService();
    Student student = Student(studentId: 1, studentName: 'Dara');
    service.adoptPet(student, Pet(petId: 1, petName: 'Mochi'));

    expect(() => service.changePet(student, Pet(petId: 2, petName: 'A' * 21)), throwsException);
    expect(student.pet!.name, 'Mochi');
  });
}
