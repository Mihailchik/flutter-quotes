import 'package:flutter/material.dart';

/// Глобальная тема приложения с настройками выделяемости всех элементов
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      
      // Настройки для выделяемости текста по умолчанию
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          // Включаем возможность выделения для всех заголовков
          fontFeatures: [FontFeature.enable('kern')],
        ),
        displayMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        displaySmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        headlineLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        headlineMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        headlineSmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        titleLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        titleMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        titleSmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        bodyLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        bodyMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        bodySmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        labelLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        labelMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        labelSmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
      ),
      
      // Настройки для выделения текста
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Colors.pink,
        selectionColor: Colors.pink,
        selectionHandleColor: Colors.pink,
      ),
      
      // Настройки AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      
      // Настройки для кнопок
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pink,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
    );
  }
  
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.pink,
        brightness: Brightness.dark,
      ),
      
      // Настройки для выделяемости текста в темной теме
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        displayMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        displaySmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        headlineLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        headlineMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        headlineSmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        titleLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        titleMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        titleSmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        bodyLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        bodyMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        bodySmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        labelLarge: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        labelMedium: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
        labelSmall: TextStyle(
          fontFeatures: [FontFeature.enable('kern')],
        ),
      ),
      
      // Настройки для выделения текста в темной теме
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Colors.pinkAccent,
        selectionColor: Colors.pinkAccent,
        selectionHandleColor: Colors.pinkAccent,
      ),
      
      // Настройки AppBar для темной темы
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      
      // Настройки для кнопок в темной теме
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pinkAccent,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
    );
  }
}