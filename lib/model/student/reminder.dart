class Reminder {
  final int hour;
  final int minute;
  bool _enabled = true;

  Reminder({
    required this.hour,
    required this.minute,
  });

  // getter
  bool get enabled => _enabled;

  void turnOff() => _enabled = false;
}
