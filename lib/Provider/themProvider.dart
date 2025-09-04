// ignore: file_names
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  void setTheme(String theme) {
    if (theme == 'Light') {
      _themeMode = ThemeMode.light;
    } else if (theme == 'Dark') {
      _themeMode = ThemeMode.dark;
    }
    notifyListeners();
  }
}
