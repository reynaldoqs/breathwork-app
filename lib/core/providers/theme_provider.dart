import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_provider.g.dart';

@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  ThemeMode build() {
    // Start with system theme as default, then load saved theme asynchronously
    _loadAndSetTheme();
    return ThemeMode.system;
  }

  void _loadAndSetTheme() async {
    final theme = await _loadTheme();
    state = theme;
  }

  Future<ThemeMode> _loadTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeIndex = prefs.getInt('theme_mode');
      if (themeIndex != null && themeIndex < ThemeMode.values.length) {
        final savedTheme = ThemeMode.values[themeIndex];
        return savedTheme;
      }
      // Return default theme if no saved theme or invalid index
      return ThemeMode.system;
    } catch (e) {
      return ThemeMode.system;
    }
  }

  Future<void> setTheme(ThemeMode themeMode) async {
    state = themeMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('theme_mode', themeMode.index);
  }
}
