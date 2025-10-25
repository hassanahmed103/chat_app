import 'package:chat_app/core/data/local/key_storge.dart';
import 'package:chat_app/core/data/local/locale_storge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeProvider = NotifierProvider<ControllerTheme, ThemeMode>(ControllerTheme.new);

class ControllerTheme extends Notifier<ThemeMode> {
  late final StorgeController _storageController;

  @override
  ThemeMode build() {
    _storageController = ref.read(localeStorageProvider.notifier);
    final ThemeMode themeMode = getThemeMode();
    return themeMode;
  }

  void changeTheme(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.system:
        state = ThemeMode.light;
        _storageController.setPrefs<bool>(key: StorageKeys.themeMode.name, value: true);
        break;
      case ThemeMode.light:
        state = ThemeMode.dark;
        _storageController.setPrefs<bool>(key: StorageKeys.themeMode.name, value: true);
        break;
      case ThemeMode.dark:
        state = ThemeMode.light;
        _storageController.setPrefs<bool>(key: StorageKeys.themeMode.name, value: false);
        break;
    }
  }

  ThemeMode getThemeMode() {
    final isDark = _storageController.getPrefs<bool>(key: StorageKeys.themeMode.name);
    switch (isDark) {
      case null:
        return ThemeMode.light;
      case true:
        return ThemeMode.dark;
      case false:
        return ThemeMode.light;
    }

  }
}
