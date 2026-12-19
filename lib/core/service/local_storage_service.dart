import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStoragePreferenceService {
  static const String languageKey = 'language';
  static const String themeKey = 'theme';
  LocalStoragePreferenceService({required this.prefs});
  final SharedPreferencesAsync prefs;

  Future<void> saveLanguage(String languageCode) async {
    await prefs.setString(languageKey, languageCode);
  }

  Future<String> getLanguage() async {
    return await prefs.getString(languageKey) ?? 'en';
  }

  Future<void> saveTheme(ThemeMode theme) async {
    await prefs.setString(themeKey, theme.name);
  }

  Future<ThemeMode> getTheme() async {
    final themeName = await prefs.getString(themeKey);
    return themeName == 'light' ? ThemeMode.light : ThemeMode.dark;
  }
}
