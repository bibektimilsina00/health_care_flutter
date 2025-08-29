import 'package:flutter/material.dart';

import '../../../app/enum/enum.dart';
import '../base_notifier.dart';

import 'theme_state.dart';

/// ThemeNotifier following SOLID principles with dependency injection
class ThemeNotifier extends BaseNotifier<ThemeState> {
  ThemeNotifier() : super(ThemeState.initial()) {
    _loadTheme();
  }

  /// Get current theme mode as enum
  AppThemeMode get themeMode {
    return AppThemeMode.fromJson(state.themeMode);
  }

  /// Load theme from storage
  Future<void> _loadTheme() async {}

  /// Toggle between light and dark theme
  Future<void> toggleTheme() async {
    final currentMode = themeMode;
    AppThemeMode newMode;

    switch (currentMode) {
      case AppThemeMode.light:
        newMode = AppThemeMode.dark;
        break;
      case AppThemeMode.dark:
        newMode = AppThemeMode.light;
        break;
      case AppThemeMode.system:
        // When system, default to dark
        newMode = AppThemeMode.dark;
        break;
    }

    await setTheme(newMode);
  }

  /// Set specific theme mode
  Future<void> setTheme(AppThemeMode newMode) async {
    updateState(state.copyWith(themeMode: newMode.toJson()));
    // TODO: Save to storage
    // await storageService.setThemeMode(newMode.toJson());
  }

  /// Check if current theme is dark
  bool get isDarkMode => themeMode == AppThemeMode.dark;

  /// Check if current theme is light
  bool get isLightMode => themeMode == AppThemeMode.light;

  /// Check if using system theme
  bool get isSystemMode => themeMode == AppThemeMode.system;
}
