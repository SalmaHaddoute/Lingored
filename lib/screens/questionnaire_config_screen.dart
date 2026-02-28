import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lingored/providers/app_state.dart';

class QuestionnaireConfig {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  bool isEnabled;
  int difficulty; // 1: Facile, 2: Moyen, 3: Difficile
  int timeLimit; // en secondes, 0 = pas de limite

  QuestionnaireConfig({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.isEnabled = true,
    this.difficulty = 1,
    this.timeLimit = 0,
  });
}

class QuestionnaireConfigScreen extends StatefulWidget {
  const QuestionnaireConfigScreen({super.key});

  @override
  State<QuestionnaireConfigScreen> createState() => _QuestionnaireConfigScreenState();
}

class _QuestionnaireConfigScreenState extends State<QuestionnaireConfigScreen> {
  late List<QuestionnaireConfig> _configs;

  @override
  void initState() {
    super.initState();
    _initializeConfigs();
  }

  void _initializeConfigs() {
    _configs = [
      QuestionnaireConfig(
        id: 'association',
        title: 'Association Mot-Image',
        description: 'Associez les mots aux images correspondantes',
        icon: Icons.image,
        difficulty: 1,
        timeLimit: 30,
      ),
      QuestionnaireConfig(
        id: 'traduction',
        title: 'Traduction',
        description: 'Traduisez les mots du français vers la langue cible',
        icon: Icons.translate,
        difficulty: 2,
        timeLimit: 20,
      ),
      QuestionnaireConfig(
        id: 'audio',
        title: 'Compréhension Audio',
        description: 'Écoutez et sélectionnez la bonne réponse',
        icon: Icons.volume_up,
        difficulty: 2,
        timeLimit: 15,
      ),
      QuestionnaireConfig(
        id: 'conjugaison',
        title: 'Conjugaison',
        description: 'Conjuguez les verbes dans différents temps',
        icon: Icons.edit,
        difficulty: 3,
        timeLimit: 45,
      ),
      QuestionnaireConfig(
        id: 'vocabulaire',
        title: 'Vocabulaire Avancé',
        description: 'Apprenez des mots plus complexes',
        icon: Icons.school,
        difficulty: 3,
        timeLimit: 25,
      ),
      QuestionnaireConfig(
        id: 'conversation',
        title: 'Conversation Simulée',
        description: 'Pratiquez des dialogues simples',
        icon: Icons.chat,
        difficulty: 2,
        timeLimit: 60,
      ),
    ];
  }

  Color _getDifficultyColor(int difficulty) {
    switch (difficulty) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getDifficultyText(int difficulty) {
    switch (difficulty) {
      case 1:
        return 'Facile';
      case 2:
        return 'Moyen';
      case 3:
        return 'Difficile';
      default:
        return 'Inconnu';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuration des Questionnaires'),
        backgroundColor: const Color(0xFFB71C1C),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFF5F5F5),
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header info
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFB71C1C).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: const Color(0xFFB71C1C).withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.settings,
                      color: const Color(0xFFB71C1C),
                      size: 30,
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Personnalisez votre apprentissage',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFFB71C1C),
                            ),
                          ),
                          Text(
                            'Activez/désactivez les exercices et ajustez la difficulté',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Configuration list
              Expanded(
                child: ListView.builder(
                  itemCount: _configs.length,
                  itemBuilder: (context, index) {
                    final config = _configs[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 15),
                      elevation: 3,
                      shadowColor: Colors.black.withOpacity(0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFB71C1C).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    config.icon,
                                    color: const Color(0xFFB71C1C),
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        config.title,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFB71C1C),
                                        ),
                                      ),
                                      Text(
                                        config.description,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Enable/Disable switch
                                Switch(
                                  value: config.isEnabled,
                                  onChanged: (value) {
                                    setState(() {
                                      config.isEnabled = value;
                                    });
                                  },
                                  activeColor: const Color(0xFFB71C1C),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            // Configuration options
                            if (config.isEnabled) ...[
                              // Difficulty selector
                              Row(
                                children: [
                                  Text(
                                    'Difficulté:',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Row(
                                      children: [1, 2, 3].map((difficulty) {
                                        final isSelected = config.difficulty == difficulty;
                                        return Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                config.difficulty = difficulty;
                                              });
                                            },
                                            child: Container(
                                              margin: const EdgeInsets.only(right: 8),
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                              decoration: BoxDecoration(
                                                color: isSelected
                                                    ? _getDifficultyColor(difficulty)
                                                    : Colors.transparent,
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: _getDifficultyColor(difficulty),
                                                ),
                                              ),
                                              child: Text(
                                                _getDifficultyText(difficulty),
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: isSelected
                                                      ? Colors.white
                                                      : _getDifficultyColor(difficulty),
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              // Time limit selector
                              Row(
                                children: [
                                  Text(
                                    'Limite de temps:',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: SliderTheme(
                                      data: SliderTheme.of(context).copyWith(
                                        activeTrackColor: const Color(0xFFB71C1C),
                                        inactiveTrackColor: Colors.grey[300],
                                        thumbColor: const Color(0xFFB71C1C),
                                        overlayColor: const Color(0xFFB71C1C).withOpacity(0.2),
                                      ),
                                      child: Slider(
                                        value: config.timeLimit.toDouble(),
                                        min: 0,
                                        max: 120,
                                        divisions: 12,
                                        onChanged: (value) {
                                          setState(() {
                                            config.timeLimit = value.round();
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFB71C1C).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      config.timeLimit == 0 ? '∞' : '${config.timeLimit}s',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFFB71C1C),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Save button
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Configuration sauvegardée!'),
                        backgroundColor: const Color(0xFFB71C1C),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB71C1C),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Sauvegarder la configuration',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
