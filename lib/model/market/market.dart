import 'treat.dart';

class Market {
  final List<Treat> _treats;

  Market({
    required List<Treat> treats,
  }) : _treats = List.unmodifiable(treats);

  // getter
  List<Treat> get treats => _treats;

  bool sells(Treat treat) => _treats.contains(treat);
}
