import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../models/user.dart';
import '../services/database_service.dart';

class AuthProvider extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;
  String? get errorMessage => _errorMessage;

  Future<void> _saveSession(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_id', user.id.toString());
    await prefs.setString('username', user.username);
  }

  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id');
    await prefs.remove('username');
  }

  Future<void> _loadSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id');
      final username = prefs.getString('username');

      if (userId != null && username != null) {
        final user = await _databaseService.getUserByUsername(username);
        if (user != null && user.id.toString() == userId) {
          _currentUser = user;
          notifyListeners();
        }
      }
    } catch (e) {
      print('Error loading session: $e');
    }
  }

  Future<bool> signUp({
    required String username,
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String avatar = '👤',
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Check if username already exists
      final existingUser = await _databaseService.getUserByUsername(username);
      if (existingUser != null) {
        _errorMessage = 'Ce nom d\'utilisateur est déjà utilisé';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Check if email already exists
      final existingEmail = await _databaseService.getUserByEmail(email);
      if (existingEmail != null) {
        _errorMessage = 'Cet email est déjà utilisé';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Hash password
      final passwordHash = sha256.convert(utf8.encode(password)).toString();

      // Create new user
      final newUser = User(
        username: username,
        email: email,
        passwordHash: passwordHash,
        firstName: firstName,
        lastName: lastName,
        createdAt: DateTime.now(),
        avatar: avatar,
      );

      final userId = await _databaseService.insertUser(newUser);
      _currentUser = newUser.copyWith(id: userId);

      // Save session
      await _saveSession(_currentUser!);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erreur lors de l\'inscription: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signIn({
    required String username,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Hash password
      final passwordHash = sha256.convert(utf8.encode(password)).toString();

      // Authenticate user
      final user = await _databaseService.authenticateUser(username, passwordHash);
      if (user == null) {
        _errorMessage = 'Nom d\'utilisateur ou mot de passe incorrect';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _currentUser = user;
      await _saveSession(user);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Erreur lors de la connexion: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      await _clearSession();
      _currentUser = null;
      notifyListeners();
    } catch (e) {
      print('Error during sign out: $e');
    }
  }

  Future<void> updateUserProfile({
    String? firstName,
    String? lastName,
    String? avatar,
  }) async {
    if (_currentUser == null) return;

    try {
      final updatedUser = _currentUser!.copyWith(
        firstName: firstName ?? _currentUser!.firstName,
        lastName: lastName ?? _currentUser!.lastName,
        avatar: avatar ?? _currentUser!.avatar,
      );

      await _databaseService.updateUser(updatedUser);
      _currentUser = updatedUser;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Erreur lors de la mise à jour du profil: $e';
      notifyListeners();
    }
  }

  Future<void> addXP(int xp) async {
    if (_currentUser == null) return;

    try {
      await _databaseService.updateUserXP(_currentUser!.id!, xp);
      final updatedUser = _currentUser!.copyWith(
        totalXP: _currentUser!.totalXP + xp,
        level: ((_currentUser!.totalXP + xp) ~/ 100) + 1,
      );
      _currentUser = updatedUser;
      notifyListeners();
    } catch (e) {
      print('Error adding XP: $e');
    }
  }

  Future<void> updateStreak(int streak) async {
    if (_currentUser == null) return;

    try {
      await _databaseService.updateUserStreak(_currentUser!.id!, streak);
      final updatedUser = _currentUser!.copyWith(streak: streak);
      _currentUser = updatedUser;
      notifyListeners();
    } catch (e) {
      print('Error updating streak: $e');
    }
  }

  Future<void> initialize() async {
    await _loadSession();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
