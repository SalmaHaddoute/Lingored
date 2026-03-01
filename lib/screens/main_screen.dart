import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lingored/providers/app_state.dart';
import 'package:lingored/providers/auth_provider.dart';
import 'package:lingored/screens/lesson_screen.dart';
import 'package:lingored/screens/questionnaire_config_screen.dart';
import 'package:lingored/widgets/lesson_card.dart';
import 'package:lingored/widgets/animated_progress_bar.dart';
import 'package:lingored/screens/language_selection_screen.dart';
import 'package:lingored/screens/profile_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key, this.selectedLanguage});

  final dynamic selectedLanguage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            return Text(
              'Salut, ${authProvider.currentUser?.firstName ?? 'Utilisateur'}!',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            );
          },
        ),
        backgroundColor: const Color(0xFFB71C1C),
        foregroundColor: Colors.white,
        elevation: 4,
        shadowColor: const Color(0xFFB71C1C).withOpacity(0.3),
        actions: [
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return IconButton(
                icon: const Icon(Icons.person),
                onPressed: () {
                  Navigator.pushNamed(context, '/profile');
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LanguageSelectionScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          return Column(
            children: [
              // Header
              Consumer2<AppState, AuthProvider>(
                builder: (context, appState, authProvider, child) {
                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFFB71C1C),
                          const Color(0xFF8B0000),
                        ],
                      ),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.white.withOpacity(0.2),
                              child: Text(
                                authProvider.currentUser?.avatar ?? '👤',
                                style: const TextStyle(fontSize: 30),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    authProvider.currentUser?.fullName ?? 'Utilisateur',
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Niveau ${authProvider.currentUser?.level ?? 1} • ${appState.targetLanguage}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.white.withOpacity(0.9),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.local_fire_department, 
                                    color: Colors.orange, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${authProvider.currentUser?.streak ?? 0}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // XP Progress Bar
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'XP Total: ${authProvider.currentUser?.totalXP ?? 0}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    'Prochain niveau: ${authProvider.currentUser?.xpToNextLevel ?? 100}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              AnimatedProgressBar(
                                progress: authProvider.currentUser?.progressToNextLevel ?? 0.0,
                                height: 8,
                                backgroundColor: Colors.white.withOpacity(0.3),
                                foregroundColor: Colors.orange,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              // Lessons section
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Cours disponibles',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Lessons list
                      Expanded(
                        child: ListView.builder(
                          itemCount: appState.lessons.length,
                          padding: EdgeInsets.zero,
                          itemBuilder: (context, index) {
                            final lesson = appState.lessons[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: LessonCard(
                                lesson: lesson,
                                onTap: () {
                                  if (lesson.isUnlocked) {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => LessonScreen(lesson: lesson),
                                      ),
                                    );
                                  }
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
