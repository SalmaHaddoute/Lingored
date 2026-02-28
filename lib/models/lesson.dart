class Lesson {
  final String id;
  final String title;
  final String icon;
  final List<Word> words;
  bool isUnlocked;
  int learnedWords;

  Lesson({
    required this.id,
    required this.title,
    required this.icon,
    required this.words,
    this.isUnlocked = false,
    this.learnedWords = 0,
  });
}

class Word {
  final String french;
  final String english;
  final String image;

  Word({
    required this.french,
    required this.english,
    required this.image,
  });
}
