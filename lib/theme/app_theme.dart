import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppRadii {
  AppRadii._();
  static const pill = 999.0;
  static const card = 20.0;
  static const cardSmall = 16.0;
  static const cardLarge = 24.0;
}

class AppShadows {
  AppShadows._();

  static List<BoxShadow> card = const [
    BoxShadow(
      color: Color.fromRGBO(43, 32, 22, 0.06),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static List<BoxShadow> coloredButton(Color color) => [
        BoxShadow(
          color: color.withValues(alpha: 0.3),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];
}

class AppTheme {
  AppTheme._();

  static ThemeData light = ThemeData(
    useMaterial3: true,
    fontFamily: 'Nunito',
    scaffoldBackgroundColor: AppColors.cream,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.orange,
      brightness: Brightness.light,
      surface: AppColors.cream,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.cream,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
    ),
  );

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    fontFamily: 'Nunito',
    scaffoldBackgroundColor: AppColors.gameBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.orange,
      brightness: Brightness.dark,
      surface: AppColors.gameBg,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.gameBg,
      foregroundColor: AppColors.gameTextOnDark,
      elevation: 0,
    ),
  );
}
