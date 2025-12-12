import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authProvider = ChangeNotifierProvider<AuthService>((ref) {
  return AuthService();
});

class AuthService extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _role; // student | teacher

  String username = "Student";
  String bio = "Hey! I'm using UniLoop.";
  String? avatarUrl;
  String? bannerUrl;

  bool get isLoggedIn => _isLoggedIn;
  bool get hasChosenRole => _role != null;
  String? get role => _role;

  // STEP 1: choose role
  void chooseRole(String r) {
    _role = r;
    notifyListeners();
  }

  // STEP 2: login (mock)
  Future<void> login(String name) async {
    await Future.delayed(const Duration(milliseconds: 500));
    username = name.isEmpty ? "Student" : name;
    _isLoggedIn = true;
    notifyListeners();
  }

  // STEP 3: signup (same as login for now)
  Future<void> signup(String name) async {
    await login(name);
  }

  // logout
  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  // update profile
  void updateProfile({
    String? newName,
    String? newBio,
    String? newAvatar,
    String? newBanner,
  }) {
    if (newName != null) username = newName;
    if (newBio != null) bio = newBio;
    avatarUrl = newAvatar;
    bannerUrl = newBanner;
    notifyListeners();
  }
}
