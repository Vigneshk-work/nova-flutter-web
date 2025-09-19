import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novo_website/core/themes/themes.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ThemeEvent {
  light,
  dark
}

class ThemeState {
  final ThemeData themeData;

  ThemeState(this.themeData);
}

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _themePreferenceKey = 'theme_preference';

  ThemeBloc() : super(ThemeState(AppThemes.darkTheme)) {
    on<ThemeEvent>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      switch (event) {
        case ThemeEvent.light:
          await prefs.setBool(_themePreferenceKey, false);
          emit(ThemeState(AppThemes.lightTheme));
          break;
        case ThemeEvent.dark:
          await prefs.setBool(_themePreferenceKey, true);
          emit(ThemeState(AppThemes.darkTheme));
          break;
      }
    });

    _loadSavedTheme();
  }

  Future<void> _loadSavedTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themePreferenceKey) ?? true;
    add(isDark ? ThemeEvent.dark : ThemeEvent.light);
  }
}
