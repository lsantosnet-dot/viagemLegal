import 'package:flutter/material.dart';

/// Design tokens da identidade visual viagemLegal.
class AppColors {
  AppColors._();

  // Fundos
  static const cream = Color(0xFFFFF8EC);
  static const cardLight = Color(0xFFFFFEFB);

  // Texto
  static const textPrimary = Color(0xFF2B2016);
  static const textSecondary = Color(0xFF8A7C68);
  static const textMuted = Color(0xFFA89A86);

  // Marca
  static const orange = Color(0xFFFF7A45);
  static const green = Color(0xFF2F7A5F);
  static const yellow = Color(0xFFFFC94A);
  static const purple = Color(0xFF8A5A9E);

  // Modo jogo (escuro)
  static const gameBg = Color(0xFF2B2016);
  static const gameSurface = Color(0xFF3A2E22);
  static const gameSurfaceAlt = Color(0xFF4A3A2A);
  static const gameTextOnDark = Color(0xFFFFF8EC);
  static const gameProgressEmpty = Color(0xFF5A4A3A);

  // Utilitários
  static const dashedBorder = Color(0xFFD8CBB5);
  static const badgeLocked = Color(0xFFE8DDC9);

  static const List<Color> playerPalette = [orange, green, yellow, purple];

  static Color playerColor(int index) =>
      playerPalette[index % playerPalette.length];
}
