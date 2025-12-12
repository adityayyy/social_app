import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final themeProvider = ChangeNotifierProvider<ThemeNotifier>((ref) => ThemeNotifier());

class ThemeNotifier extends ChangeNotifier {
  final _storage = const FlutterSecureStorage();
  ThemeMode _themeMode = ThemeMode.system;

  ThemeNotifier() {
    _load();
  }

  ThemeMode get themeMode => _themeMode;

  Future<void> _load() async {
    final s = await _storage.read(key: 'themeMode');
    if (s == 'light') _themeMode = ThemeMode.light;
    else if (s == 'dark') _themeMode = ThemeMode.dark;
    else _themeMode = ThemeMode.system;
    notifyListeners();
  }

  Future<void> setLight() async {
    _themeMode = ThemeMode.light;
    await _storage.write(key: 'themeMode', value: 'light');
    notifyListeners();
  }

  Future<void> setDark() async {
    _themeMode = ThemeMode.dark;
    await _storage.write(key: 'themeMode', value: 'dark');
    notifyListeners();
  }

  Future<void> setSystem() async {
    _themeMode = ThemeMode.system;
    await _storage.write(key: 'themeMode', value: 'system');
    notifyListeners();
  }

  Future<void> toggle() async {
    if (_themeMode == ThemeMode.dark) {
      await setLight();
    } else {
      await setDark();
    }
  }
}
