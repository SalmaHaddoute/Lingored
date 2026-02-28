import 'package:flutter/material.dart';
import 'package:lingored/models/lesson.dart';

class AppState extends ChangeNotifier {
  String _username = 'Apprenant';
  int _level = 1;
  int _xp = 0;
  int _dailyXp = 0;
  int _dailyGoal = 50;
  List<Lesson> _lessons = [];
  bool _hasStarted = false;
  int _streak = 0;
  DateTime? _lastPlayDate;
  List<String> _achievements = [];
  int _totalCorrectAnswers = 0;
  int _totalQuestions = 0;
  String _targetLanguage = 'Anglais';
  String _sourceLanguage = 'Français';
  String _selectedLanguageCode = 'GB'; // Code de la langue sélectionnée

  // Getters
  String get username => _username;
  int get level => _level;
  int get xp => _xp;
  int get dailyXp => _dailyXp;
  int get dailyGoal => _dailyGoal;
  List<Lesson> get lessons => _lessons;
  bool get hasStarted => _hasStarted;
  int get streak => _streak;
  DateTime? get lastPlayDate => _lastPlayDate;
  List<String> get achievements => _achievements;
  int get totalCorrectAnswers => _totalCorrectAnswers;
  int get totalQuestions => _totalQuestions;
  String get targetLanguage => _targetLanguage;
  String get sourceLanguage => _sourceLanguage;
  String get selectedLanguageCode => _selectedLanguageCode;

  double get accuracy => _totalQuestions > 0 
      ? (_totalCorrectAnswers / _totalQuestions * 100) 
      : 0.0;

  void setTargetLanguage(String language, String languageCode) {
    _targetLanguage = language;
    _selectedLanguageCode = languageCode;
    _updateLessonsForLanguage(languageCode);
    notifyListeners();
  }

  void setSourceLanguage(String language) {
    _sourceLanguage = language;
    notifyListeners();
  }

  void _updateLessonsForLanguage(String languageCode) {
    // Mettre à jour les leçons en fonction de la langue choisie
    switch (languageCode) {
      case 'FR': // Apprendre le français (cours en français)
        _lessons = [
          Lesson(
            id: 'salutations_fr',
            title: 'Les salutations',
            icon: '👋',
            words: [
              Word(french: 'Bonjour', english: 'Hello', image: '👋'),
              Word(french: 'Au revoir', english: 'Goodbye', image: '👋'),
              Word(french: 'Merci', english: 'Thank you', image: '🙏'),
              Word(french: 'S\'il vous plaît', english: 'Please', image: '🙏'),
              Word(french: 'Excusez-moi', english: 'Excuse me', image: '🙋'),
              Word(french: 'Désolé', english: 'Sorry', image: '😔'),
              Word(french: 'Oui', english: 'Yes', image: '👍'),
              Word(french: 'Non', english: 'No', image: '👎'),
              Word(french: 'Comment allez-vous?', english: 'How are you?', image: '🤔'),
              Word(french: 'Bienvenue', english: 'Welcome', image: '🏠'),
            ],
            isUnlocked: true,
          ),
          Lesson(
            id: 'nombres_fr',
            title: 'Les nombres',
            icon: '🔢',
            words: [
              Word(french: 'Un', english: 'One', image: '1️⃣'),
              Word(french: 'Deux', english: 'Two', image: '2️⃣'),
              Word(french: 'Trois', english: 'Three', image: '3️⃣'),
              Word(french: 'Quatre', english: 'Four', image: '4️⃣'),
              Word(french: 'Cinq', english: 'Five', image: '5️⃣'),
              Word(french: 'Six', english: 'Six', image: '6️⃣'),
              Word(french: 'Sept', english: 'Seven', image: '7️⃣'),
              Word(french: 'Huit', english: 'Eight', image: '8️⃣'),
              Word(french: 'Neuf', english: 'Nine', image: '9️⃣'),
              Word(french: 'Dix', english: 'Ten', image: '🔟'),
            ],
          ),
        ];
        break;
      case 'SA': // Apprendre l'arabe (cours entièrement en arabe)
        _lessons = [
          Lesson(
            id: 'salutations_ar',
            title: 'التحيات',
            icon: '👋',
            words: [
              Word(french: 'مرحبا', english: 'Hello', image: '👋'),
              Word(french: 'وداعا', english: 'Goodbye', image: '👋'),
              Word(french: 'شكرا', english: 'Thank you', image: '🙏'),
              Word(french: 'من فضلك', english: 'Please', image: '🙏'),
              Word(french: 'عذرا', english: 'Excuse me', image: '🙋'),
              Word(french: 'آسف', english: 'Sorry', image: '😔'),
              Word(french: 'نعم', english: 'Yes', image: '👍'),
              Word(french: 'لا', english: 'No', image: '�'),
              Word(french: 'كيف حالك؟', english: 'How are you?', image: '🤔'),
              Word(french: 'أهلا بك', english: 'Welcome', image: '🏠'),
            ],
            isUnlocked: true,
          ),
          Lesson(
            id: 'nombres_ar',
            title: 'الأرقام',
            icon: '🔢',
            words: [
              Word(french: 'واحد', english: 'One', image: '1️⃣'),
              Word(french: 'اثنان', english: 'Two', image: '2️⃣'),
              Word(french: 'ثلاثة', english: 'Three', image: '3️⃣'),
              Word(french: 'أربعة', english: 'Four', image: '4️⃣'),
              Word(french: 'خمسة', english: 'Five', image: '5️⃣'),
              Word(french: 'ستة', english: 'Six', image: '6️⃣'),
              Word(french: 'سبعة', english: 'Seven', image: '7️⃣'),
              Word(french: 'ثمانية', english: 'Eight', image: '8️⃣'),
              Word(french: 'تسعة', english: 'Nine', image: '9️⃣'),
              Word(french: 'عشرة', english: 'Ten', image: '🔟'),
            ],
          ),
        ];
        break;
      case 'GB': // Apprendre l'anglais (cours entièrement en anglais)
        _lessons = [
          Lesson(
            id: 'salutations_en',
            title: 'Greetings',
            icon: '👋',
            words: [
              Word(french: 'Hello', english: 'Hello', image: '👋'),
              Word(french: 'Goodbye', english: 'Goodbye', image: '👋'),
              Word(french: 'Thank you', english: 'Thank you', image: '🙏'),
              Word(french: 'Please', english: 'Please', image: '🙏'),
              Word(french: 'Excuse me', english: 'Excuse me', image: '🙋'),
              Word(french: 'Sorry', english: 'Sorry', image: '😔'),
              Word(french: 'Yes', english: 'Yes', image: '👍'),
              Word(french: 'No', english: 'No', image: '👎'),
              Word(french: 'How are you?', english: 'How are you?', image: '🤔'),
              Word(french: 'Welcome', english: 'Welcome', image: '🏠'),
            ],
            isUnlocked: true,
          ),
          Lesson(
            id: 'nombres_en',
            title: 'Numbers',
            icon: '🔢',
            words: [
              Word(french: 'One', english: 'One', image: '1️⃣'),
              Word(french: 'Two', english: 'Two', image: '2️⃣'),
              Word(french: 'Three', english: 'Three', image: '3️⃣'),
              Word(french: 'Four', english: 'Four', image: '4️⃣'),
              Word(french: 'Five', english: 'Five', image: '5️⃣'),
              Word(french: 'Six', english: 'Six', image: '6️⃣'),
              Word(french: 'Seven', english: 'Seven', image: '7️⃣'),
              Word(french: 'Eight', english: 'Eight', image: '8️⃣'),
              Word(french: 'Nine', english: 'Nine', image: '9️⃣'),
              Word(french: 'Ten', english: 'Ten', image: '🔟'),
            ],
          ),
        ];
        break;
      case 'ES': // Apprendre l'espagnol (cours entièrement en espagnol)
        _lessons = [
          Lesson(
            id: 'salutations_es',
            title: 'Los saludos',
            icon: '👋',
            words: [
              Word(french: 'Hola', english: 'Hello', image: '👋'),
              Word(french: 'Adiós', english: 'Goodbye', image: '👋'),
              Word(french: 'Gracias', english: 'Thank you', image: '🙏'),
              Word(french: 'Por favor', english: 'Please', image: '🙏'),
              Word(french: 'Disculpe', english: 'Excuse me', image: '🙋'),
              Word(french: 'Lo siento', english: 'Sorry', image: '😔'),
              Word(french: 'Sí', english: 'Yes', image: '👍'),
              Word(french: 'No', english: 'No', image: '👎'),
              Word(french: '¿Cómo estás?', english: 'How are you?', image: '🤔'),
              Word(french: 'Bienvenido', english: 'Welcome', image: '🏠'),
            ],
            isUnlocked: true,
          ),
          Lesson(
            id: 'nombres_es',
            title: 'Los números',
            icon: '🔢',
            words: [
              Word(french: 'Uno', english: 'One', image: '1️⃣'),
              Word(french: 'Dos', english: 'Two', image: '2️⃣'),
              Word(french: 'Tres', english: 'Three', image: '3️⃣'),
              Word(french: 'Cuatro', english: 'Four', image: '4️⃣'),
              Word(french: 'Cinco', english: 'Five', image: '5️⃣'),
              Word(french: 'Seis', english: 'Six', image: '6️⃣'),
              Word(french: 'Siete', english: 'Seven', image: '7️⃣'),
              Word(french: 'Ocho', english: 'Eight', image: '8️⃣'),
              Word(french: 'Nueve', english: 'Nine', image: '9️⃣'),
              Word(french: 'Diez', english: 'Ten', image: '🔟'),
            ],
          ),
        ];
        break;
    }
  }

  AppState() {
    _initializeLessons();
  }

  void _initializeLessons() {
    _lessons = [
      Lesson(
        id: 'salutations',
        title: 'Les salutations',
        icon: '👋',
        words: [
          Word(french: 'Bonjour', english: 'Hello', image: '👋'),
          Word(french: 'Au revoir', english: 'Goodbye', image: '👋'),
          Word(french: 'Merci', english: 'Thank you', image: '🙏'),
          Word(french: 'S\'il vous plaît', english: 'Please', image: '🙏'),
          Word(french: 'Excusez-moi', english: 'Excuse me', image: '🙋'),
          Word(french: 'Désolé', english: 'Sorry', image: '😔'),
          Word(french: 'Oui', english: 'Yes', image: '👍'),
          Word(french: 'Non', english: 'No', image: '👎'),
          Word(french: 'Comment allez-vous?', english: 'How are you?', image: '🤔'),
          Word(french: 'Bienvenue', english: 'Welcome', image: '🏠'),
        ],
        isUnlocked: true,
      ),
      Lesson(
        id: 'nombres',
        title: 'Les nombres',
        icon: '🔢',
        words: [
          Word(french: 'Un', english: 'One', image: '1️⃣'),
          Word(french: 'Deux', english: 'Two', image: '2️⃣'),
          Word(french: 'Trois', english: 'Three', image: '3️⃣'),
          Word(french: 'Quatre', english: 'Four', image: '4️⃣'),
          Word(french: 'Cinq', english: 'Five', image: '5️⃣'),
          Word(french: 'Six', english: 'Six', image: '6️⃣'),
          Word(french: 'Sept', english: 'Seven', image: '7️⃣'),
          Word(french: 'Huit', english: 'Eight', image: '8️⃣'),
          Word(french: 'Neuf', english: 'Nine', image: '9️⃣'),
          Word(french: 'Dix', english: 'Ten', image: '🔟'),
        ],
      ),
      Lesson(
        id: 'animaux',
        title: 'Les animaux',
        icon: '🐾',
        words: [
          Word(french: 'Chien', english: 'Dog', image: '🐕'),
          Word(french: 'Chat', english: 'Cat', image: '🐈'),
          Word(french: 'Oiseau', english: 'Bird', image: '🐦'),
          Word(french: 'Poisson', english: 'Fish', image: '🐟'),
          Word(french: 'Cheval', english: 'Horse', image: '🐴'),
          Word(french: 'Vache', english: 'Cow', image: '🐄'),
          Word(french: 'Mouton', english: 'Sheep', image: '🐑'),
          Word(french: 'Cochon', english: 'Pig', image: '🐷'),
          Word(french: 'Lion', english: 'Lion', image: '🦁'),
          Word(french: 'Éléphant', english: 'Elephant', image: '🐘'),
        ],
      ),
      Lesson(
        id: 'famille',
        title: 'La famille',
        icon: '👨‍👩‍👧‍👦',
        words: [
          Word(french: 'Père', english: 'Father', image: '👨'),
          Word(french: 'Mère', english: 'Mother', image: '👩'),
          Word(french: 'Fils', english: 'Son', image: '👦'),
          Word(french: 'Fille', english: 'Daughter', image: '👧'),
          Word(french: 'Frère', english: 'Brother', image: '👦'),
          Word(french: 'Sœur', english: 'Sister', image: '👧'),
          Word(french: 'Grand-père', english: 'Grandfather', image: '👴'),
          Word(french: 'Grand-mère', english: 'Grandmother', image: '👵'),
          Word(french: 'Oncle', english: 'Uncle', image: '👨‍🦱'),
          Word(french: 'Tante', english: 'Aunt', image: '👩‍🦰'),
        ],
      ),
      Lesson(
        id: 'nourriture',
        title: 'La nourriture',
        icon: '🍽️',
        words: [
          Word(french: 'Pain', english: 'Bread', image: '🍞'),
          Word(french: 'Fromage', english: 'Cheese', image: '🧀'),
          Word(french: 'Pomme', english: 'Apple', image: '🍎'),
          Word(french: 'Banane', english: 'Banana', image: '🍌'),
          Word(french: 'Lait', english: 'Milk', image: '🥛'),
          Word(french: 'Eau', english: 'Water', image: '💧'),
          Word(french: 'Viande', english: 'Meat', image: '🥩'),
          Word(french: 'Poisson', english: 'Fish', image: '🐟'),
          Word(french: 'Riz', english: 'Rice', image: '🍚'),
          Word(french: 'Pâtes', english: 'Pasta', image: '🍝'),
        ],
      ),
    ];
  }

  void startApp() {
    _hasStarted = true;
    notifyListeners();
  }

  void addXp(int amount) {
    _xp += amount;
    _dailyXp += amount;
    
    // Check for level up (every 100 XP)
    if (_xp >= _level * 100) {
      _level++;
    }
    
    notifyListeners();
  }

  void updateLessonProgress(String lessonId, int learnedWords) {
    final lessonIndex = _lessons.indexWhere((lesson) => lesson.id == lessonId);
    if (lessonIndex != -1) {
      _lessons[lessonIndex].learnedWords = learnedWords;
      
      // Unlock next lesson if this one is completed
      if (learnedWords >= _lessons[lessonIndex].words.length && lessonIndex < _lessons.length - 1) {
        _lessons[lessonIndex + 1].isUnlocked = true;
      }
      
      notifyListeners();
    }
  }

  void resetDailyProgress() {
    _dailyXp = 0;
    notifyListeners();
  }
}
