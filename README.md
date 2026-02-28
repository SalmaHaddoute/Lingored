# LingoRed

Une application mobile Flutter d'apprentissage de langues inspirée de Duolingo avec un thème rouge.

## Description

LingoRed est une application simple d'apprentissage de l'anglais qui permet aux utilisateurs de progresser à travers différentes leçons avec des exercices interactifs. L'application utilise un thème rouge dominant et stocke toutes les données en mémoire sans persistance.

## Fonctionnalités

- **Écran de bienvenue** avec logo et options de démarrage
- **Tableau de bord** avec progression utilisateur et objectifs quotidiens
- **5 leçons interactives** : Salutations, Nombres, Animaux, Famille, Nourriture
- **3 types d'exercices** par leçon :
  - Association mot-image
  - Traduction français-anglais
  - Exercices audio simulés
- **Système de points** avec XP et niveaux
- **Feedback visuel** pour les réponses correctes/incorrectes

## Structure du projet

```
lib/
├── main.dart                 # Point d'entrée de l'application
├── models/
│   └── lesson.dart          # Modèles de données pour les leçons
├── providers/
│   └── app_state.dart      # Gestion d'état avec Provider
├── screens/
│   ├── welcome_screen.dart # Écran de bienvenue
│   ├── main_screen.dart    # Tableau de bord principal
│   ├── lesson_screen.dart  # Écran d'exercices
│   └── results_screen.dart# Écran de résultats
└── widgets/
    ├── lesson_card.dart    # Carte de leçon réutilisable
    └── exercise_widget.dart # Widget d'exercice interactif
```

## Prérequis

- Flutter SDK 3.0+
- Dart SDK compatible avec Flutter
- Un éditeur de code (VS Code, Android Studio, etc.)

## Installation

1. **Clonez ou téléchargez** le projet dans votre répertoire de travail

2. **Naviguez** vers le répertoire du projet :
   ```bash
   cd lingored
   ```

3. **Installez les dépendances** :
   ```bash
   flutter pub get
   ```

4. **Vérifiez la configuration** :
   ```bash
   flutter doctor
   ```

5. **Lancez l'application** :
   - Sur un émulateur : `flutter run`
   - Sur un appareil physique : `flutter run` (avec appareil connecté)
   - Pour le web : `flutter run -d chrome`

## Utilisation

1. **Commencez** par l'écran de bienvenue en appuyant sur "Commencer"
2. **Choisissez une leçon** disponible dans le tableau de bord
3. **Répondez aux exercices** en sélectionnant les bonnes réponses
4. **Gagnez de l'XP** et débloquez de nouvelles leçons
5. **Suivez votre progression** quotidienne dans le tableau de bord

## Thème et Design

- **Couleur primaire** : Rouge (#E53935)
- **Couleur secondaire** : Blanc
- **Arrière-plan** : Gris clair (#F5F5F5)
- **Boutons** : Coins arrondis (30px)
- **Cartes** : Ombres légères et coins arrondis (15px)

## Données

L'application utilise des données simulées stockées en mémoire :
- 5 leçons avec 10 mots chacune
- Progression non persistante (perdue à la fermeture)
- Système de points basé sur les bonnes réponses

## Technologies utilisées

- **Flutter** : Framework de développement mobile
- **Provider** : Gestion d'état
- **Material Design** : Composants UI

## Auteur

Développé avec Flutter selon les spécifications fournies.

## Licence

Projet éducatif - Usage libre.
