enum TreatType { food, drink }

class Treat {
  final int _treatId;
  final String treatName;
  final TreatType treatType;
  final int price;
  final int fullness;

  Treat({
    required this._treatId,
    required this.treatName,
    required this.treatType,
    required this.price,
    required this.fullness,
  });

  // getter
  int get id => _treatId;
  String get name => treatName;
}
