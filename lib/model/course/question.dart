class Question {
  final String questionText;
  final List<String> _choices;
  final int correctIndex;
  final String hint;

  Question({
    required this.questionText,
    required List<String> choices,
    required this.correctIndex,
    required this.hint,
  }) : _choices = List.unmodifiable(choices);

  // getter
  List<String> get choices => _choices;

  bool isCorrect(int choiceIndex) => choiceIndex == correctIndex;
}
