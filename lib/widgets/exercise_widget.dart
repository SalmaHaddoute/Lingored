import 'package:flutter/material.dart';
import 'package:lingored/models/lesson.dart';
import 'dart:math';

class ExerciseWidget extends StatefulWidget {
  final int exerciseType;
  final Word word;
  final List<Word> allWords;
  final Function(String, bool) onAnswer;
  final bool showFeedback;
  final bool isCorrect;
  final String targetLanguageCode; // Ajout du code de langue cible

  const ExerciseWidget({
    super.key,
    required this.exerciseType,
    required this.word,
    required this.allWords,
    required this.onAnswer,
    this.showFeedback = false,
    this.isCorrect = false,
    this.targetLanguageCode = 'GB', // Valeur par défaut
  });

  @override
  State<ExerciseWidget> createState() => _ExerciseWidgetState();
}

class _ExerciseWidgetState extends State<ExerciseWidget> {
  List<String> options = [];
  String? selectedOption;
  bool answered = false;

  @override
  void initState() {
    super.initState();
    _generateOptions();
  }

  @override
  void didUpdateWidget(ExerciseWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Regenerate options if word or exerciseType changes
    if (oldWidget.word != widget.word || oldWidget.exerciseType != widget.exerciseType) {
      setState(() {
        selectedOption = null;
        answered = false;
        _generateOptions();
      });
    }
  }

  void _generateOptions() {
    final random = Random();
    final correctAnswer = _getCorrectAnswer();
    options = [correctAnswer];

    // Add 3 random wrong answers
    while (options.length < 4) {
      final randomWord = widget.allWords[random.nextInt(widget.allWords.length)];
      final wrongAnswer = _getAnswerForType(randomWord);
      if (!options.contains(wrongAnswer) && wrongAnswer != correctAnswer) {
        options.add(wrongAnswer);
      }
    }

    // Shuffle options
    options.shuffle();
  }

  String _getCorrectAnswer() {
    switch (widget.exerciseType) {
      case 0: // Image-word association
        return _getTargetLanguageWord(widget.word);
      case 1: // Translation
        return _getTargetLanguageWord(widget.word);
      case 2: // Audio (simulated)
        return _getTargetLanguageWord(widget.word);
      default:
        return _getTargetLanguageWord(widget.word);
    }
  }

  String _getTargetLanguageWord(Word word) {
    // Retourne le mot dans la langue cible choisie
    switch (widget.targetLanguageCode) {
      case 'FR': // Apprendre le français
        return word.french;
      case 'SA': // Apprendre l'arabe
        return word.french; // Les mots arabes sont déjà dans word.french
      case 'ES': // Apprendre l'espagnol
        return word.french; // Les mots espagnols sont déjà dans word.french
      case 'GB': // Apprendre l'anglais
      default:
        return word.english;
    }
  }

  String _getAnswerForType(Word word) {
    switch (widget.exerciseType) {
      case 0: // Image-word association
        return _getTargetLanguageWord(word);
      case 1: // Translation
        return _getTargetLanguageWord(word);
      case 2: // Audio (simulated)
        return _getTargetLanguageWord(word);
      default:
        return _getTargetLanguageWord(word);
    }
  }

  void _handleAnswer(String answer) {
    if (answered) return;
    
    setState(() {
      selectedOption = answer;
      answered = true;
    });

    final correct = answer == _getCorrectAnswer();
    widget.onAnswer(answer, correct);
  }

  Widget _buildExerciseContent() {
    switch (widget.exerciseType) {
      case 0: // Image-word association
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFB71C1C).withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFFB71C1C).withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Text(
                _getQuestionText(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFB71C1C),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFB71C1C).withOpacity(0.3),
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFB71C1C).withOpacity(0.2),
                    blurRadius: 15,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  widget.word.image,
                  style: const TextStyle(fontSize: 60),
                ),
              ),
            ),
          ],
        );
      case 1: // Translation
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFB71C1C).withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFFB71C1C).withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Text(
                _getQuestionText(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFB71C1C),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFFB71C1C),
                    const Color(0xFF8B0000),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFB71C1C).withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Text(
                _getSourceLanguageWord(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        );
      case 2: // Audio (simulated)
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFB71C1C).withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFFB71C1C).withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Text(
                _getQuestionText(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFB71C1C),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 1,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(Icons.volume_up, color: Colors.white),
                          const SizedBox(width: 10),
                          Text('🔊 Audio en cours de lecture...'),
                        ],
                      ),
                      backgroundColor: const Color(0xFFB71C1C),
                      duration: const Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.volume_up, size: 32),
                label: const Text('Écouter', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB71C1C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                  shadowColor: const Color(0xFFB71C1C).withOpacity(0.3),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Mot: "${_getSourceLanguageWord()}"',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  String _getQuestionText() {
    // Retourne toujours les questions en français (langue de l'application)
    switch (widget.exerciseType) {
      case 0: // Image-word association
        return 'Quelle est cette image?';
      case 1: // Translation
        return 'Traduisez ce mot:';
      case 2: // Audio (simulated)
        return 'Écoutez et choisissez la bonne réponse:';
      default:
        return 'Quelle est cette image?';
    }
  }

  String _getSourceLanguageWord() {
    // Retourne le mot dans la langue source (français)
    return widget.word.french;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Exercise content
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height * 0.4,
              ),
              child: IntrinsicHeight(
                child: _buildExerciseContent(),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // Answer options
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: options.asMap().entries.map((entry) {
                final index = entry.key;
                final option = entry.value;
                final isCorrectOption = option == _getCorrectAnswer();
                final isSelected = option == selectedOption;

                Color backgroundColor = Colors.white;
                Color textColor = Colors.black87;
                Color borderColor = Colors.grey[300]!;

                if (widget.showFeedback) {
                  if (isCorrectOption) {
                    backgroundColor = Colors.green[100]!;
                    textColor = Colors.green[800]!;
                    borderColor = Colors.green[600]!;
                  } else if (isSelected && !isCorrectOption) {
                    backgroundColor = Colors.red[100]!;
                    textColor = Colors.red[800]!;
                    borderColor = Colors.red[600]!;
                  }
                } else if (isSelected) {
                  backgroundColor = Theme.of(context).primaryColor.withOpacity(0.1);
                  borderColor = Theme.of(context).primaryColor;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: answered ? null : () => _handleAnswer(option),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: backgroundColor,
                        foregroundColor: textColor,
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          side: BorderSide(color: borderColor, width: 2),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: borderColor, width: 2),
                              color: isSelected ? borderColor : Colors.transparent,
                            ),
                            child: Center(
                              child: Text(
                                String.fromCharCode(65 + index), // A, B, C, D
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: isSelected ? Colors.white : textColor,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              option,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
