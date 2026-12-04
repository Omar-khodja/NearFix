import 'package:fixnear/core/service/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit({required this.localStorage}) : super(ThemeMode.dark) {
    loadTheme();
  }
  final LocalStoragePreferenceService localStorage;
  void loadTheme() async {
    final theme = await localStorage.getTheme();

    await localStorage.saveTheme(theme);
  }

  void toggleTheme() async {
    final theme = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(theme);
    await localStorage.saveTheme(theme);
  }
}
