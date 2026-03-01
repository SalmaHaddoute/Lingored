# 📚 Documentation LingoRed - Application d'Apprentissage des Langues

## 🌟 Vue d'Ensemble

LingoRed est une application mobile Flutter conçue pour l'apprentissage des langues avec un système de gamification. Elle permet aux utilisateurs d'apprendre le français, l'arabe, l'anglais et l'espagnol à travers des leçons interactives et des exercices.

---

## 📁 Structure des Fichiers Principaux

### 🎯 Fichiers Principaux
- `main.dart` - Point d'entrée de l'application
- `pubspec.yaml` - Dépendances et configuration du projet
- `README.md` - Documentation générale du projet

### 📂 Écrans (Screens)
- `lib/screens/main_screen.dart` - Écran principal avec les cours
- `lib/screens/lesson_screen.dart` - Écran de leçon interactive
- `lib/screens/profile_screen.dart` - Écran de profil utilisateur
- `lib/screens/login_screen.dart` - Écran de connexion
- `taille/signup_screen.dart` - Écran d'inscription
- `lib/screens/results_screen.dart` - Écran des résultats après exercice

### 🧩 Composants (Widgets)
- `lib/widgets/lesson_card.dart` - Carte de leçon sur l'écran principal
- `lib/widgets/exercise_widget.dart` - Widget d'exercice interactif
- `lib/widgets/language_selector.dart` - Sélecteur de langue
- `lib/widgets/progress_bar.dart` - Barre de progression animée

### 🏗️ Architecture
- `lib/providers/app_state.dart` - Gestion de l'état de l'application
- `lib/providers/auth_provider.dart` - Gestion de l'authentification
- `lib/services/database_service.dart` - Service de base de données SQLite
- `lib/models/user.dart` - Modèle de données utilisateur
- `lib/models/lesson.dart` - Modèle de données de leçon
- `lib/models/word.dart` - Modèle de données de mot

---

## 📱 Description Détaillée des Écrans

### 🏠 Main Screen (`main_screen.dart`)
**Fonction :** Écran principal qui présente tous les cours disponibles

**Composants principaux :**
- **AppBar** : Barre supérieure avec le nom de l'application et le profil utilisateur
- **Sélecteur de langue** : Permet de choisir la langue à apprendre
- **Section utilisateur** : Affiche le niveau, l'XP et la série de l'utilisateur
- **Grille de cours** : Affiche toutes les leçons disponibles avec leur statut
- **Carte de leçon** : Carte cliquable pour chaque leçon

**Fonctionnalités :**
- Affichage des 8 cours par langue (salutations, nombres, animaux, couleurs, aliments, vêtements, famille, transports)
- Indicateurs de progression et de verrouillage
- Navigation vers les écrans de profil et de leçon
- Système de gamification avec XP et niveaux

---

### 📖 Lesson Screen (`lesson_screen.dart`)
**Fonction :** Écran interactif pour apprendre les mots d'une leçon

**Composants principaux :**
- **Header** : Titre de la leçon et bouton de retour
- **ExerciseWidget** : Widget principal pour les exercices interactifs
- **Barre de progression** : Affiche la progression dans la leçon
- **Système de feedback** : Messages de succès ou d'erreur

**Fonctionnalités :**
- 10 exercices par leçon avec différents types (choix multiple, traduction, etc.)
- Animation et feedback visuel pour les réponses
- Attribution de points XP après complétion
- Navigation automatique vers l'écran des résultats

---

### 👤 Profile Screen (`profile_screen.dart`)
**Fonction :** Gestion du profil utilisateur avec animations modernes

**Composants principaux :**
- **Avatar animé** : Avatar cliquable avec sélection parmi 19 options
- **Informations utilisateur** : Nom, email, username avec mise en forme moderne
- **Statistiques** : Niveau, XP total, série actuelle avec barre de progression
- **Formulaire d'édition** : Modification des informations personnelles
- **Bouton de déconnexion** : Permet de se déconnecter de l'application

**Fonctionnalités :**
- Sélection d'avatar avec dialogue stylisé
- Affichage des statistiques de progression
- Édition du profil utilisateur
- Animation d'apparition des éléments
- Design moderne avec effets visuels et dégradés

---

### 🔐 Login Screen (`login_screen.dart`)
**Fonction :** Écran de connexion des utilisateurs

**Composants principaux :**
- **Avatar sélectionnable** : Avatar cliquable avec 19 options
- **Formulaire de connexion** : Champs username et mot de passe
- **Bouton de connexion** : Validation et authentification
- **Lien d'inscription** : Navigation vers l'écran d'inscription
- **Messages d'erreur** : Affichage des erreurs de connexion

**Fonctionnalités :**
- Sélection d'avatar personnalisé
- Validation des champs de formulaire
- Authentification sécurisée avec mots de passe hashés
- Navigation vers l'écran principal après connexion
- Design moderne avec dégradés et ombres

---

### 📝 Signup Screen (`signup_screen.dart`)
**Fonction :** Écran d'inscription des nouveaux utilisateurs

**Composants principaux :**
- **Avatar sélectionnable** : Avatar cliquable avec 19 options
- **Formulaire d'inscription** : Champs username, email, mot de passe, prénom, nom
- **Validation** : Vérification de la force du mot de passe
- **Bouton d'inscription** : Création du compte utilisateur
- **Lien de connexion** : Navigation vers l'écran de connexion

**Fonctionnalités :**
- Sélection d'avatar personnalisé dès l'inscription
- Validation en temps réel des champs
- Création de compte avec sauvegarde en base de données
- Attribution automatique du niveau 1 et avatar par défaut
- Design cohérent avec l'écran de connexion

---

### 🏆 Results Screen (`results_screen.dart`)
**Fonction :** Écran affichant les résultats après complétion d'une leçon

**Composants principaux :**
- **Score final** : Points obtenus et pourcentage de réussite
- **Liste des réponses** : Affichage des réponses correctes et incorrectes
- **Boutons de navigation** : Retour au menu principal ou recommencer la leçon
- **Animation de célébration** : Effet visuel pour les bons scores

**Fonctionnalités :**
- Calcul du score et du pourcentage de réussite
- Attribution des points XP à l'utilisateur
- Révision des erreurs commises
- Navigation vers le menu principal ou répétition de la leçon

---

## 🧩 Description des Widgets Principaux

### 📋 Lesson Card (`lesson_card.dart`)
**Fonction :** Carte cliquable représentant une leçon dans la grille principale

**Propriétés :**
- `lesson` : Objet Lesson contenant les informations de la leçon
- `isUnlocked` : Indique si la leçon est accessible
- `progress` : Pourcentage de complétion de la leçon

**Fonctionnalités :**
- Affichage du titre, de l'icône et du statut de la leçon
- Indicateur de progression visuel
- Animation au clic
- Navigation vers l'écran de leçon

---

### 🎯 Exercise Widget (`exercise_widget.dart`)
**Fonction :** Widget principal pour les exercices interactifs

**Types d'exercices :**
- **Choix multiple** : Sélectionner la bonne traduction parmi plusieurs options
- **Traduction** : Traduire un mot dans la langue cible
- **Association** : Associer un mot à une image ou un son

**Fonctionnalités :**
- Validation des réponses en temps réel
- Feedback visuel immédiat
- Animation de succès ou d'erreur
- Support multilingue dynamique

---

### 🌍 Language Selector (`language_selector.dart`)
**Fonction :** Permet de choisir la langue cible pour l'apprentissage

**Langues disponibles :**
- 🇫🇷 Français (FR)
- 🇸🇦 Arabe (SA)
- 🇬🇧 Anglais (GB)
- 🇪🇸 Espagnol (ES)

**Fonctionnalités :**
- Mise à jour automatique des cours selon la langue sélectionnée
- Sauvegarde de la préférence utilisateur
- Interface intuitive avec drapeaux des pays

---

### 📊 Progress Bar (`progress_bar.dart`)
**Fonction :** Barre de progression animée pour visualiser l'avancement

**Utilisations :**
- Progression dans une leçon
- Progression vers le niveau suivant
- Progression quotidienne vers l'objectif XP

**Fonctionnalités :**
- Animation fluide avec transitions
- Personnalisable avec différentes couleurs
- Indicateurs de pourcentage et texte

---

## 🏗️ Architecture et Services

### 🗄️ AppState (`app_state.dart`)
**Fonction :** Gestion de l'état global de l'application

**Responsabilités :**
- Gestion des leçons selon la langue sélectionnée
- Suivi de la progression utilisateur
- Configuration des paramètres par défaut
- Notification des changements d'état

**Fonctionnalités :**
- `_updateLessonsForLanguage()` : Met à jour les leçons selon la langue
- `setTargetLanguage()` : Change la langue cible
- `completeLesson()` : Marque une leçon comme complétée

---

### 🔐 AuthProvider (`auth_provider.dart`)
**Fonction :** Gestion de l'authentification et des données utilisateur

**Responsabilités :**
- Connexion et déconnexion des utilisateurs
- Création et mise à jour des comptes
- Sauvegarde des sessions utilisateur
- Gestion des avatars et des statistiques

**Fonctionnalités :**
- `signIn()` : Connexion d'un utilisateur existant
- `signUp()` : Création d'un nouveau compte
- `signOut()` : Déconnexion et nettoyage
- `updateUserProfile()` : Mise à jour des informations utilisateur

---

### 💾 Database Service (`database_service.dart`)
**Fonction :** Service de base de données SQLite

**Responsabilités :**
- Initialisation de la base de données
- CRUD operations sur les utilisateurs
- CRUD operations sur les leçons
- Gestion des transactions et erreurs

**Fonctionnalités :**
- `initDatabase()` : Crée et configure la base de données
- `insertUser()` : Insère un nouvel utilisateur
- `getUserByUsername()` : Récupère un utilisateur par son nom
- `updateUser()` : Met à jour les informations utilisateur

---

## 📊 Modèles de Données

### 👤 User (`user.dart`)
**Fonction :** Modèle de données pour les informations utilisateur

**Champs :**
- `id` : Identifiant unique
- `username` : Nom d'utilisateur unique
- `email` : Adresse email
- `firstName` : Prénom
- `lastName` : Nom
- `avatar` : Avatar sélectionné (emoji)
- `totalXP` : Points d'expérience totaux
- `streak` : Série de jours consécutifs
- `level` : Niveau actuel
- `createdAt` : Date de création

**Fonctionnalités :**
- `fullName` : Retourne le nom complet
- `xpToNextLevel` : Calcule l'XP nécessaire pour le niveau suivant
- `progressToNextLevel` : Calcule la progression vers le niveau suivant

---

### 📚 Lesson (`lesson.dart`)
**Fonction :** Modèle de données pour les leçons

**Champs :**
- `id` : Identifiant unique de la leçon
- `title` : Titre de la leçon
- `icon` : Icône représentant la leçon
- `words` : Liste des mots à apprendre
- `isUnlocked` : Indique si la leçon est accessible
- `progress` : Pourcentage de complétion

**Fonctionnalités :**
- Gestion du statut de déverrouillage
- Suivi de la progression utilisateur
- Support multilingue

---

### 📝 Word (`word.dart`)
**Fonction :** Modèle de données pour les mots à apprendre

**Champs :**
- `french` : Traduction française
- `english` : Traduction anglaise
- `image` : Émoji ou image représentant le mot

**Fonctionnalités :**
- Support multilingue
- Représentation visuelle avec émojis
- Structure flexible pour différentes langues

---

## 🎮 Flux Utilisateur Typique

### 1. **Première Utilisation**
1. **Écran d'accueil** → Sélection de la langue
2. **Inscription** → Création du compte avec avatar
3. **Écran principal** → Découverte des cours disponibles
4. **Première leçon** → Apprentissage interactif
5. **Résultats** → Visualisation des progrès

### 2. **Utilisation Quotidienne**
1. **Connexion** → Accès au profil personnalisé
2. **Écran principal** → Choix d'une leçon
3. **Apprentissage** → Exercices interactifs
4. **Progression** : Déblocage de nouveaux cours
5. **Profil** : Suivi des statistiques et progression

### 3. **Gestion du Profil**
1. **Écran de profil** → Modification des informations
2. **Avatar** : Personnalisation visuelle
3. **Statistiques** : Consultation des progrès
4. **Déconnexion** : Session terminée

---

## 🔧 Configuration et Dépendances

### 📦 Dépendances Principales (`pubspec.yaml`)
- `flutter` : Framework de développement
- `provider` : Gestion d'état
- `sqflite` : Base de données locale
- `shared_preferences` : Préférences utilisateur
- `crypto` : Hashage des mots de passe

### 🎨 Thème et Design
- **Couleurs principales** : Rouge (`#B71C1C`) et nuances
- **Style** : Moderne avec dégradés et ombres
- **Animations** : Transitions fluides et feedback visuel
- **Responsive** : Adaptation aux différentes tailles d'écran

---

## 🚀 Fonctionnalités Avancées

### 🎯 Gamification
- **Système de niveaux** : Déblocage progressif des cours
- **Points d'expérience (XP)** : Récompense pour la progression
- **Série quotidienne** : Encourage la régularité
- **Badges et récompenses** : Motivation continue

### 🌍 Multilinguisme
- **4 langues supportées** : Français, Arabe, Anglais, Espagnol
- **Traduction dynamique** : Adaptation selon la langue cible
- **Interface localisée** : Messages et contenus adaptés
- **Cours spécifiques** : Contenu culturellement approprié

### 💾 Persistance des Données
- **Base de données locale** : Sauvegarde SQLite
- **Sessions utilisateur** : Connexion automatique
- **Progression sauvegardée** : Continuité de l'apprentissage
- **Synchronisation** : Maintien de l'état utilisateur

---

## 🔄 Navigation et Flux

### 📱 Navigation Principale
```
Main Screen
├── Lesson Screen
│   ├── Exercise Widget
│   └── Results Screen
├── Profile Screen
├── Login/Signup Screens
└── Back to Main Screen
```

### 🔄 Navigation Secondaire
```
Main Screen
├── Language Selector
├── User Profile
└── Settings/Preferences
```

---

## 🛠️ Développement et Maintenance

### 📁 Structure des Répertoires
```
lib/
├── main.dart
├── models/
│   ├── user.dart
│   ├── lesson.dart
│   └── word.dart
├── providers/
│   ├── app_state.dart
│   └── auth_provider.dart
├── services/
│   └── database_service.dart
├── screens/
│   ├── main_screen.dart
│   ├── lesson_screen.dart
│   ├── profile_screen.dart
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   └── results_screen.dart
├── widgets/
│   ├── lesson_card.dart
│   ├── exercise_widget.dart
│   ├── language_selector.dart
│   └── progress_bar.dart
└── utils/
    └── constants.dart
```

### 🔧 Commandes Utiles
```bash
# Lancer l'application
flutter run

# Nettoyer le code
flutter analyze

# Construire pour production
flutter build apk
flutter build ios

# Tester les tests
flutter test
```

---

## 📈 Évolution et Roadmap

### 🎯 Version Actuelle
- ✅ Système d'authentification complet
- ✅ 4 langues avec 8 cours chacune
- ✅ Système de gamification fonctionnel
- ✅ Interface moderne et responsive
- ✅ Base de données locale

### 🚀 Prochaines Améliorations
- 📊 Tableau de bord des statistiques
- 🎵 Mode d'apprentissage avec reconnaissance vocale
- 🏆 Classements et badges supplémentaires
- 📱 Mode hors ligne amélioré
- 🌐 Synchronisation cloud optionnelle

---

## 📞 Support et Contact

### 🐛 Résolution des Problèmes
1. **Problèmes de connexion** : Vérifier les identifiants et mots de passe
2. **Problèmes de progression** : Consulter les statistiques dans le profil
3. **Problèmes de langue** : Vérifier le sélecteur de langue en haut de l'écran

### 📚 Ressources Complémentaires
- Documentation Flutter officielle
- Tutoriels sur la base de données SQLite
- Guides sur les animations Flutter
- Documentation sur Provider pattern

---

## 🎉 Conclusion

LingoRed est une application complète d'apprentissage des langues qui combine :
- **Pédagogie adaptative** avec des exercices interactifs
- **Gamification motivante** avec des systèmes de progression
- **Interface moderne** avec des animations fluides
- **Support multilingue** pour un public international
- **Architecture robuste** pour une évolutivité technique

L'application est conçue pour offrir une expérience d'apprentissage engageante et efficace, adaptée aux besoins des apprenants de tous niveaux. 🚀✨
