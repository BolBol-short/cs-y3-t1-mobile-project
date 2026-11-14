class Student {
  final int _studentId;
  final String studentName;
  List<int> coursesById = [];
  int? petId;
  int coins;
  int exp;

  Student({ 
    required this._studentId, 
    required this.studentName, 
    this.coins = 0,
    this.exp = 0,
  });

  // getter
  int get id => _studentId;
  String get name => studentName;
}