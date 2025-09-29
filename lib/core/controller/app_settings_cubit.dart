import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../services/shared_prefs.dart' as SharedPrefs;
import 'app_settings_state.dart';

class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit()
      : super(const AppSettingsState(
    locale: Locale('en'),
    themeMode: ThemeMode.light,
  ));

  Future<void> init() async {
    final String? savedLang = await SharedPrefs.getLanguage();
    final ThemeMode? savedTheme = await SharedPrefs.getThemeMode();

    emit(AppSettingsState(
      locale: Locale(savedLang ?? 'en'),
      themeMode: savedTheme ?? ThemeMode.light,
    ));
  }

  void changeLanguage(String languageCode) {
    final newState = state.copyWith(locale: Locale(languageCode));
    SharedPrefs.saveLanguage(languageCode);
    emit(newState);
  }

  void setThemeMode(ThemeMode mode) {
    final newState = state.copyWith(themeMode: mode);
    SharedPrefs.saveThemeMode(mode);
    emit(newState);
  }

  bool isDark() => state.themeMode == ThemeMode.dark;
}
