import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lingored/providers/auth_provider.dart';
import 'package:lingored/providers/app_state.dart';
import 'package:lingored/models/lesson.dart';
import 'package:lingored/screens/results_screen.dart';
import 'package:lingored/widgets/exercise_widget.dart';

class LessonScreen extends StatefulWidget {
  final Lesson lesson;

  const LessonScreen({super.key, required this.lesson});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen>
    with TickerProviderStateMixin {
  int currentExerciseIndex = 0;
  int correctAnswers = 0;
  List<bool> exerciseResults = [];
  bool showFeedback = false;
  bool isCorrect = false;
  late AnimationController _controller;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _resetProgressAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final words = widget.lesson.words;
    if (currentExerciseIndex >= words.length) {
      // All exercises completed, show results
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        // Add XP to user
        final authProvider = Provider.of<AuthProvider>(context, listen: false);
        await authProvider.addXP(correctAnswers * 10);
        
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => ResultsScreen(
              correctAnswers: correctAnswers,
              totalQuestions: words.length,
              xpGained: correctAnswers * 10,
              lesson: widget.lesson,
            ),
          ),
        );
      });
      return const SizedBox.shrink();
    }

    final currentWord = words[currentExerciseIndex];
    final exerciseType = currentExerciseIndex % 3; // 0: image-word, 1: translation, 2: audio

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFB71C1C),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          widget.lesson.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.close, size: 24),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${currentExerciseIndex + 1}/${words.length}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: AnimatedBuilder(
            animation: _progressAnimation,
            builder: (context, child) {
              return Container(
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: (currentExerciseIndex + 1) / words.length,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white,
                          Colors.white.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator with animation
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question ${currentExerciseIndex + 1}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFB71C1C),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFB71C1C).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: const Color(0xFFB71C1C).withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        '${((currentExerciseIndex + 1) / words.length * 100).round()}%',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFB71C1C),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Animated progress bar
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: (currentExerciseIndex + 1) / words.length,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFB71C1C),
                            const Color(0xFF8B0000),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFB71C1C).withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Exercise content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: ExerciseWidget(
                exerciseType: exerciseType,
                word: currentWord,
                allWords: words,
                onAnswer: (selectedAnswer, correct) {
                  setState(() {
                    isCorrect = correct;
                    showFeedback = true;
                    if (correct) {
                      correctAnswers++;
                    }
                    exerciseResults.add(correct);
                  });

                  // Show feedback briefly then continue
                  Future.delayed(const Duration(milliseconds: 1500), () {
                    if (mounted) {
                      setState(() {
                        showFeedback = false;
                        currentExerciseIndex++;
                      });
                      _resetProgressAnimation();
                    }
                  });
                },
                showFeedback: showFeedback,
                isCorrect: isCorrect,
                targetLanguageCode: context.read<AppState>().selectedLanguageCode,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
