class Lesson {
  final int _lessonId;
  final String lessonName;
  

  Lesson({
    required this._lessonId, 
    required this.lessonName, 
  });

  int get id => _lessonId;
  String get name => lessonName;
}