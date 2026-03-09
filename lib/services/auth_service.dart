// lib/services/auth_service.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AuthService extends ChangeNotifier {
  static const String _usersKey = 'registered_users';
  static const String _currentUserKey = 'current_user';

  Map<String, dynamic>? _currentUser;
  bool _isLoading = false;

  Map<String, dynamic>? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;

  // Load saved session
  Future<void> loadSavedSession() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_currentUserKey);

      if (userJson != null) {
        _currentUser = json.decode(userJson);
        print('Loaded user: $_currentUser');
      }
    } catch (e) {
      print('Error loading session: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get all registered users
  Future<List<Map<String, dynamic>>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);

    if (usersJson != null) {
      return List<Map<String, dynamic>>.from(json.decode(usersJson));
    }
    return [];
  }

  // Save users
  Future<void> _saveUsers(List<Map<String, dynamic>> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, json.encode(users));
  }

  // Register new user
  Future<String?> register({
    required String username,
    required String email,
    required String password,
    String? fullName,
  }) async {
    try {
      final users = await _getUsers();
      print('Existing users: $users');

      if (users.any((user) => user['email'] == email)) {
        return 'Email already exists';
      }

      if (users.any((user) => user['username'] == username)) {
        return 'Username already taken';
      }

      // FIXED: Para sa default na pangalan, kunin ang display name
      String defaultFullName = fullName ?? username.replaceFirst('@', '');

      final newUser = {
        'id': DateTime.now().millisecondsSinceEpoch,
        'username': username,
        'email': email,
        'password': password,
        'fullName': defaultFullName,
        'bio': '🎵 Music lover | 🎧 Always listening to something\n✨ Sharing my favorite tracks daily',
        'website': '',
        'location': '',
        'createdAt': DateTime.now().toIso8601String(),
      };

      users.add(newUser);
      await _saveUsers(users);
      print('New user registered: $newUser');

      return null;
    } catch (e) {
      print('Registration error: $e');
      return 'An error occurred: $e';
    }
  }

  // Login user
  Future<String?> login(String email, String password) async {
    try {
      final users = await _getUsers();
      print('Attempting login with email: $email');

      final user = users.firstWhere(
            (u) => u['email'] == email && u['password'] == password,
        orElse: () => {},
      );

      if (user.isNotEmpty) {
        print('Login successful for user: $user');
        _currentUser = user;
        await _saveCurrentSession(user);
        notifyListeners();
        return null;
      }

      return 'Invalid email or password';
    } catch (e) {
      print('Login error: $e');
      return 'An error occurred: $e';
    }
  }

  // Login with username
  Future<String?> loginWithUsername(String username, String password) async {
    try {
      final users = await _getUsers();
      print('Attempting login with username: $username');

      final user = users.firstWhere(
            (u) => u['username'] == username && u['password'] == password,
        orElse: () => {},
      );

      if (user.isNotEmpty) {
        print('Login successful for user: $user');
        _currentUser = user;
        await _saveCurrentSession(user);
        notifyListeners();
        return null;
      }

      return 'Invalid username or password';
    } catch (e) {
      print('Login error: $e');
      return 'An error occurred: $e';
    }
  }

  // UPDATE PROFILE - NEW FUNCTION
  Future<void> updateProfile({
    required String displayName,
    required String bio,
    required String website,
    required String location,
    String? profileImagePath, // <-- ADD THIS PARAMETER
  }) async {
    try {
      if (_currentUser == null) return;

      final users = await _getUsers();

      final userIndex = users.indexWhere((u) => u['id'] == _currentUser!['id']);
      if (userIndex != -1) {
        users[userIndex]['fullName'] = displayName;
        users[userIndex]['bio'] = bio;
        users[userIndex]['website'] = website;
        users[userIndex]['location'] = location;
        if (profileImagePath != null) {
          users[userIndex]['profileImagePath'] = profileImagePath; // <-- SAVE IMAGE PATH
        }

        await _saveUsers(users);

        _currentUser = users[userIndex];
        await _saveCurrentSession(_currentUser!);

        notifyListeners();
      }
    } catch (e) {
      print('Error updating profile: $e');
    }
  }

  // Save current user session
  Future<void> _saveCurrentSession(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUserKey, json.encode(user));
  }

  // Logout
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_currentUserKey);
      _currentUser = null;
      print('User logged out');
    } catch (e) {
      print('Error logging out: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear all users (for testing)
  Future<void> clearAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_usersKey);
    await prefs.remove(_currentUserKey);
    _currentUser = null;
    print('All users cleared');
  }
}