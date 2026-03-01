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
      case 'FR': // Apprendre le français (cours entièrement en français)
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
          Lesson(
            id: 'animaux_fr',
            title: 'Les animaux',
            icon: '🦁',
            words: [
              Word(french: 'Chien', english: 'Dog', image: '🐕'),
              Word(french: 'Chat', english: 'Cat', image: '🐈'),
              Word(french: 'Lion', english: 'Lion', image: '🦁'),
              Word(french: 'Éléphant', english: 'Elephant', image: '🐘'),
              Word(french: 'Girafe', english: 'Giraffe', image: '🦒'),
              Word(french: 'Singe', english: 'Monkey', image: '🐵'),
              Word(french: 'Cheval', english: 'Horse', image: '🐴'),
              Word(french: 'Vache', english: 'Cow', image: '🐄'),
              Word(french: 'Cochon', english: 'Pig', image: '🐷'),
              Word(french: 'Mouton', english: 'Sheep', image: '🐑'),
            ],
          ),
          Lesson(
            id: 'couleurs_fr',
            title: 'Les couleurs',
            icon: '🎨',
            words: [
              Word(french: 'Rouge', english: 'Red', image: '🔴'),
              Word(french: 'Bleu', english: 'Blue', image: '🔵'),
              Word(french: 'Vert', english: 'Green', image: '🟢'),
              Word(french: 'Jaune', english: 'Yellow', image: '🟡'),
              Word(french: 'Noir', english: 'Black', image: '⚫'),
              Word(french: 'Blanc', english: 'White', image: '⚪'),
              Word(french: 'Orange', english: 'Orange', image: '🟠'),
              Word(french: 'Violet', english: 'Purple', image: '🟣'),
              Word(french: 'Rose', english: 'Pink', image: '🌸'),
              Word(french: 'Gris', english: 'Gray', image: '⬜'),
            ],
          ),
          Lesson(
            id: 'aliments_fr',
            title: 'Les aliments',
            icon: '🍎',
            words: [
              Word(french: 'Pomme', english: 'Apple', image: '🍎'),
              Word(french: 'Banane', english: 'Banana', image: '🍌'),
              Word(french: 'Orange', english: 'Orange', image: '🍊'),
              Word(french: 'Pain', english: 'Bread', image: '🍞'),
              Word(french: 'Fromage', english: 'Cheese', image: '🧀'),
              Word(french: 'Lait', english: 'Milk', image: '🥛'),
              Word(french: 'Viande', english: 'Meat', image: '🥩'),
              Word(french: 'Poisson', english: 'Fish', image: '🐟'),
              Word(french: 'Riz', english: 'Rice', image: '🍚'),
              Word(french: 'Pâtes', english: 'Pasta', image: '🍝'),
            ],
          ),
          Lesson(
            id: 'vetements_fr',
            title: 'Les vêtements',
            icon: '👕',
            words: [
              Word(french: 'Chemise', english: 'Shirt', image: '👕'),
              Word(french: 'Pantalon', english: 'Pants', image: '👖'),
              Word(french: 'Robe', english: 'Dress', image: '👗'),
              Word(french: 'Chaussures', english: 'Shoes', image: '👟'),
              Word(french: 'Chapeau', english: 'Hat', image: '🎩'),
              Word(french: 'Manteau', english: 'Coat', image: '🧥'),
              Word(french: 'Jupe', english: 'Skirt', image: '👗'),
              Word(french: 'T-shirt', english: 'T-shirt', image: '👕'),
              Word(french: 'Short', english: 'Shorts', image: '🩳'),
              Word(french: 'Veste', english: 'Jacket', image: '🧥'),
            ],
          ),
          Lesson(
            id: 'famille_fr',
            title: 'La famille',
            icon: '👨‍👩‍👧‍👦',
            words: [
              Word(french: 'Père', english: 'Father', image: '👨'),
              Word(french: 'Mère', english: 'Mother', image: '👩'),
              Word(french: 'Frère', english: 'Brother', image: '👦'),
              Word(french: 'Sœur', english: 'Sister', image: '👧'),
              Word(french: 'Grand-père', english: 'Grandfather', image: '👴'),
              Word(french: 'Grand-mère', english: 'Grandmother', image: '👵'),
              Word(french: 'Fils', english: 'Son', image: '👦'),
              Word(french: 'Fille', english: 'Daughter', image: '👧'),
              Word(french: 'Bébé', english: 'Baby', image: '👶'),
              Word(french: 'Oncle', english: 'Uncle', image: '👨‍🦰'),
            ],
          ),
          Lesson(
            id: 'transports_fr',
            title: 'Les transports',
            icon: '🚗',
            words: [
              Word(french: 'Voiture', english: 'Car', image: '🚗'),
              Word(french: 'Bus', english: 'Bus', image: '🚌'),
              Word(french: 'Train', english: 'Train', image: '🚂'),
              Word(french: 'Avion', english: 'Plane', image: '✈️'),
              Word(french: 'Bateau', english: 'Boat', image: '⛵'),
              Word(french: 'Vélo', english: 'Bicycle', image: '🚲'),
              Word(french: 'Moto', english: 'Motorcycle', image: '🏍️'),
              Word(french: 'Métro', english: 'Subway', image: '🚇'),
              Word(french: 'Taxi', english: 'Taxi', image: '🚕'),
              Word(french: 'Camion', english: 'Truck', image: '🚚'),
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
              Word(french: 'لا', english: 'No', image: '👎'),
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
          Lesson(
            id: 'animaux_ar',
            title: 'الحيوانات',
            icon: '🦁',
            words: [
              Word(french: 'كلب', english: 'Dog', image: '🐕'),
              Word(french: 'قطة', english: 'Cat', image: '🐈'),
              Word(french: 'أسد', english: 'Lion', image: '🦁'),
              Word(french: 'فيل', english: 'Elephant', image: '🐘'),
              Word(french: 'زرافة', english: 'Giraffe', image: '🦒'),
              Word(french: 'قرد', english: 'Monkey', image: '🐵'),
              Word(french: 'حصان', english: 'Horse', image: '🐴'),
              Word(french: 'بقرة', english: 'Cow', image: '🐄'),
              Word(french: 'خنزير', english: 'Pig', image: '🐷'),
              Word(french: 'خروف', english: 'Sheep', image: '🐑'),
            ],
          ),
          Lesson(
            id: 'couleurs_ar',
            title: 'الألوان',
            icon: '🎨',
            words: [
              Word(french: 'أحمر', english: 'Red', image: '🔴'),
              Word(french: 'أزرق', english: 'Blue', image: '🔵'),
              Word(french: 'أخضر', english: 'Green', image: '🟢'),
              Word(french: 'أصفر', english: 'Yellow', image: '🟡'),
              Word(french: 'أسود', english: 'Black', image: '⚫'),
              Word(french: 'أبيض', english: 'White', image: '⚪'),
              Word(french: 'برتقالي', english: 'Orange', image: '🟠'),
              Word(french: 'بنفسجي', english: 'Purple', image: '🟣'),
              Word(french: 'وردي', english: 'Pink', image: '🌸'),
              Word(french: 'رمادي', english: 'Gray', image: '⬜'),
            ],
          ),
          Lesson(
            id: 'aliments_ar',
            title: 'الأطعمة',
            icon: '🍎',
            words: [
              Word(french: 'تفاح', english: 'Apple', image: '🍎'),
              Word(french: 'موز', english: 'Banana', image: '🍌'),
              Word(french: 'برتقال', english: 'Orange', image: '🍊'),
              Word(french: 'خبز', english: 'Bread', image: '🍞'),
              Word(french: 'جبن', english: 'Cheese', image: '🧀'),
              Word(french: 'حليب', english: 'Milk', image: '🥛'),
              Word(french: 'لحم', english: 'Meat', image: '🥩'),
              Word(french: 'سمك', english: 'Fish', image: '🐟'),
              Word(french: 'رز', english: 'Rice', image: '🍚'),
              Word(french: 'معكرونة', english: 'Pasta', image: '🍝'),
            ],
          ),
          Lesson(
            id: 'vetements_ar',
            title: 'الملابس',
            icon: '👕',
            words: [
              Word(french: 'قميص', english: 'Shirt', image: '👕'),
              Word(french: 'بنطلون', english: 'Pants', image: '👖'),
              Word(french: 'فستان', english: 'Dress', image: '👗'),
              Word(french: 'أحذية', english: 'Shoes', image: '👟'),
              Word(french: 'قبعة', english: 'Hat', image: '🎩'),
              Word(french: 'معطف', english: 'Coat', image: '🧥'),
              Word(french: 'تنورة', english: 'Skirt', image: '👗'),
              Word(french: 'تي شيرت', english: 'T-shirt', image: '👕'),
              Word(french: 'شورت', english: 'Shorts', image: '🩳'),
              Word(french: 'سترة', english: 'Jacket', image: '🧥'),
            ],
          ),
          Lesson(
            id: 'famille_ar',
            title: 'الأسرة',
            icon: '👨‍👩‍👧‍👦',
            words: [
              Word(french: 'أب', english: 'Father', image: '👨'),
              Word(french: 'أم', english: 'Mother', image: '👩'),
              Word(french: 'أخ', english: 'Brother', image: '👦'),
              Word(french: 'أخت', english: 'Sister', image: '👧'),
              Word(french: 'جد', english: 'Grandfather', image: '👴'),
              Word(french: 'جدة', english: 'Grandmother', image: '👵'),
              Word(french: 'ابن', english: 'Son', image: '👦'),
              Word(french: 'بنت', english: 'Daughter', image: '👧'),
              Word(french: 'طفل', english: 'Baby', image: '👶'),
              Word(french: 'عم', english: 'Uncle', image: '👨‍🦰'),
            ],
          ),
          Lesson(
            id: 'transports_ar',
            title: 'وسائل النقل',
            icon: '🚗',
            words: [
              Word(french: 'سيارة', english: 'Car', image: '🚗'),
              Word(french: 'حافلة', english: 'Bus', image: '🚌'),
              Word(french: 'قطار', english: 'Train', image: '🚂'),
              Word(french: 'طائرة', english: 'Plane', image: '✈️'),
              Word(french: 'قارب', english: 'Boat', image: '⛵'),
              Word(french: 'دراجة', english: 'Bicycle', image: '🚲'),
              Word(french: 'دراجة نارية', english: 'Motorcycle', image: '🏍️'),
              Word(french: 'مترو', english: 'Subway', image: '🚇'),
              Word(french: 'سيارة أجرة', english: 'Taxi', image: '🚕'),
              Word(french: 'شاحنة', english: 'Truck', image: '🚚'),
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
          Lesson(
            id: 'animaux_en',
            title: 'Animals',
            icon: '🦁',
            words: [
              Word(french: 'Dog', english: 'Dog', image: '🐕'),
              Word(french: 'Cat', english: 'Cat', image: '🐈'),
              Word(french: 'Lion', english: 'Lion', image: '🦁'),
              Word(french: 'Elephant', english: 'Elephant', image: '🐘'),
              Word(french: 'Giraffe', english: 'Giraffe', image: '🦒'),
              Word(french: 'Monkey', english: 'Monkey', image: '🐵'),
              Word(french: 'Horse', english: 'Horse', image: '🐴'),
              Word(french: 'Cow', english: 'Cow', image: '🐄'),
              Word(french: 'Pig', english: 'Pig', image: '🐷'),
              Word(french: 'Sheep', english: 'Sheep', image: '🐑'),
            ],
          ),
          Lesson(
            id: 'couleurs_en',
            title: 'Colors',
            icon: '🎨',
            words: [
              Word(french: 'Red', english: 'Red', image: '🔴'),
              Word(french: 'Blue', english: 'Blue', image: '🔵'),
              Word(french: 'Green', english: 'Green', image: '🟢'),
              Word(french: 'Yellow', english: 'Yellow', image: '🟡'),
              Word(french: 'Black', english: 'Black', image: '⚫'),
              Word(french: 'White', english: 'White', image: '⚪'),
              Word(french: 'Orange', english: 'Orange', image: '🟠'),
              Word(french: 'Purple', english: 'Purple', image: '🟣'),
              Word(french: 'Pink', english: 'Pink', image: '🌸'),
              Word(french: 'Gray', english: 'Gray', image: '⬜'),
            ],
          ),
          Lesson(
            id: 'aliments_en',
            title: 'Food',
            icon: '🍎',
            words: [
              Word(french: 'Apple', english: 'Apple', image: '🍎'),
              Word(french: 'Banana', english: 'Banana', image: '🍌'),
              Word(french: 'Orange', english: 'Orange', image: '🍊'),
              Word(french: 'Bread', english: 'Bread', image: '🍞'),
              Word(french: 'Cheese', english: 'Cheese', image: '🧀'),
              Word(french: 'Milk', english: 'Milk', image: '🥛'),
              Word(french: 'Meat', english: 'Meat', image: '🥩'),
              Word(french: 'Fish', english: 'Fish', image: '🐟'),
              Word(french: 'Rice', english: 'Rice', image: '🍚'),
              Word(french: 'Pasta', english: 'Pasta', image: '🍝'),
            ],
          ),
          Lesson(
            id: 'vetements_en',
            title: 'Clothing',
            icon: '👕',
            words: [
              Word(french: 'Shirt', english: 'Shirt', image: '👕'),
              Word(french: 'Pants', english: 'Pants', image: '👖'),
              Word(french: 'Dress', english: 'Dress', image: '👗'),
              Word(french: 'Shoes', english: 'Shoes', image: '👟'),
              Word(french: 'Hat', english: 'Hat', image: '🎩'),
              Word(french: 'Coat', english: 'Coat', image: '🧥'),
              Word(french: 'Skirt', english: 'Skirt', image: '👗'),
              Word(french: 'T-shirt', english: 'T-shirt', image: '👕'),
              Word(french: 'Shorts', english: 'Shorts', image: '🩳'),
              Word(french: 'Jacket', english: 'Jacket', image: '🧥'),
            ],
          ),
          Lesson(
            id: 'famille_en',
            title: 'Family',
            icon: '👨‍👩‍👧‍👦',
            words: [
              Word(french: 'Father', english: 'Father', image: '👨'),
              Word(french: 'Mother', english: 'Mother', image: '👩'),
              Word(french: 'Brother', english: 'Brother', image: '👦'),
              Word(french: 'Sister', english: 'Sister', image: '👧'),
              Word(french: 'Grandfather', english: 'Grandfather', image: '👴'),
              Word(french: 'Grandmother', english: 'Grandmother', image: '👵'),
              Word(french: 'Son', english: 'Son', image: '👦'),
              Word(french: 'Daughter', english: 'Daughter', image: '👧'),
              Word(french: 'Baby', english: 'Baby', image: '👶'),
              Word(french: 'Uncle', english: 'Uncle', image: '👨‍🦰'),
            ],
          ),
          Lesson(
            id: 'transports_en',
            title: 'Transportation',
            icon: '🚗',
            words: [
              Word(french: 'Car', english: 'Car', image: '🚗'),
              Word(french: 'Bus', english: 'Bus', image: '🚌'),
              Word(french: 'Train', english: 'Train', image: '🚂'),
              Word(french: 'Plane', english: 'Plane', image: '✈️'),
              Word(french: 'Boat', english: 'Boat', image: '⛵'),
              Word(french: 'Bicycle', english: 'Bicycle', image: '🚲'),
              Word(french: 'Motorcycle', english: 'Motorcycle', image: '🏍️'),
              Word(french: 'Subway', english: 'Subway', image: '🚇'),
              Word(french: 'Taxi', english: 'Taxi', image: '🚕'),
              Word(french: 'Truck', english: 'Truck', image: '🚚'),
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
          Lesson(
            id: 'animaux_es',
            title: 'Los animales',
            icon: '🦁',
            words: [
              Word(french: 'Perro', english: 'Dog', image: '🐕'),
              Word(french: 'Gato', english: 'Cat', image: '🐈'),
              Word(french: 'León', english: 'Lion', image: '🦁'),
              Word(french: 'Elefante', english: 'Elephant', image: '🐘'),
              Word(french: 'Jirafa', english: 'Giraffe', image: '🦒'),
              Word(french: 'Mono', english: 'Monkey', image: '🐵'),
              Word(french: 'Caballo', english: 'Horse', image: '🐴'),
              Word(french: 'Vaca', english: 'Cow', image: '🐄'),
              Word(french: 'Cerdo', english: 'Pig', image: '🐷'),
              Word(french: 'Oveja', english: 'Sheep', image: '🐑'),
            ],
          ),
          Lesson(
            id: 'couleurs_es',
            title: 'Los colores',
            icon: '🎨',
            words: [
              Word(french: 'Rojo', english: 'Red', image: '🔴'),
              Word(french: 'Azul', english: 'Blue', image: '🔵'),
              Word(french: 'Verde', english: 'Green', image: '🟢'),
              Word(french: 'Amarillo', english: 'Yellow', image: '🟡'),
              Word(french: 'Negro', english: 'Black', image: '⚫'),
              Word(french: 'Blanco', english: 'White', image: '⚪'),
              Word(french: 'Naranja', english: 'Orange', image: '🟠'),
              Word(french: 'Morado', english: 'Purple', image: '🟣'),
              Word(french: 'Rosa', english: 'Pink', image: '🌸'),
              Word(french: 'Gris', english: 'Gray', image: '⬜'),
            ],
          ),
          Lesson(
            id: 'aliments_es',
            title: 'Los alimentos',
            icon: '🍎',
            words: [
              Word(french: 'Manzana', english: 'Apple', image: '🍎'),
              Word(french: 'Plátano', english: 'Banana', image: '🍌'),
              Word(french: 'Naranja', english: 'Orange', image: '🍊'),
              Word(french: 'Pan', english: 'Bread', image: '🍞'),
              Word(french: 'Queso', english: 'Cheese', image: '🧀'),
              Word(french: 'Leche', english: 'Milk', image: '🥛'),
              Word(french: 'Carne', english: 'Meat', image: '🥩'),
              Word(french: 'Pescado', english: 'Fish', image: '🐟'),
              Word(french: 'Arroz', english: 'Rice', image: '🍚'),
              Word(french: 'Pasta', english: 'Pasta', image: '🍝'),
            ],
          ),
          Lesson(
            id: 'vetements_es',
            title: 'La ropa',
            icon: '👕',
            words: [
              Word(french: 'Camisa', english: 'Shirt', image: '👕'),
              Word(french: 'Pantalón', english: 'Pants', image: '👖'),
              Word(french: 'Vestido', english: 'Dress', image: '👗'),
              Word(french: 'Zapatos', english: 'Shoes', image: '👟'),
              Word(french: 'Sombrero', english: 'Hat', image: '🎩'),
              Word(french: 'Abrigo', english: 'Coat', image: '🧥'),
              Word(french: 'Falda', english: 'Skirt', image: '👗'),
              Word(french: 'Camiseta', english: 'T-shirt', image: '👕'),
              Word(french: 'Pantalón corto', english: 'Shorts', image: '🩳'),
              Word(french: 'Chaqueta', english: 'Jacket', image: '🧥'),
            ],
          ),
          Lesson(
            id: 'famille_es',
            title: 'La familia',
            icon: '👨‍👩‍👧‍👦',
            words: [
              Word(french: 'Padre', english: 'Father', image: '👨'),
              Word(french: 'Madre', english: 'Mother', image: '👩'),
              Word(french: 'Hermano', english: 'Brother', image: '👦'),
              Word(french: 'Hermana', english: 'Sister', image: '👧'),
              Word(french: 'Abuelo', english: 'Grandfather', image: '👴'),
              Word(french: 'Abuela', english: 'Grandmother', image: '👵'),
              Word(french: 'Hijo', english: 'Son', image: '👦'),
              Word(french: 'Hija', english: 'Daughter', image: '👧'),
              Word(french: 'Bebé', english: 'Baby', image: '👶'),
              Word(french: 'Tío', english: 'Uncle', image: '👨‍🦰'),
            ],
          ),
          Lesson(
            id: 'transports_es',
            title: 'Los transportes',
            icon: '🚗',
            words: [
              Word(french: 'Coche', english: 'Car', image: '🚗'),
              Word(french: 'Autobús', english: 'Bus', image: '🚌'),
              Word(french: 'Tren', english: 'Train', image: '🚂'),
              Word(french: 'Avión', english: 'Plane', image: '✈️'),
              Word(french: 'Barco', english: 'Boat', image: '⛵'),
              Word(french: 'Bicicleta', english: 'Bicycle', image: '🚲'),
              Word(french: 'Motocicleta', english: 'Motorcycle', image: '🏍️'),
              Word(french: 'Metro', english: 'Subway', image: '🚇'),
              Word(french: 'Taxi', english: 'Taxi', image: '🚕'),
              Word(french: 'Camión', english: 'Truck', image: '🚚'),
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
