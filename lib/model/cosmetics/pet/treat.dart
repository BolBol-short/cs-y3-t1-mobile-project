enum TreatType { food, drink }

class Treat {
  final int _treatId;
  final String treatName;
  final TreatType treatType;

  Treat({
    required this._treatId,
    required this.treatName,
    required this.treatType,
  });

  int get id => _treatId;
}