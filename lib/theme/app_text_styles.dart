import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Estilos tipográficos: Baloo 2 para títulos/branding, Nunito para corpo.
class AppTextStyles {
  AppTextStyles._();

  static const _baloo = 'Baloo2';
  static const _nunito = 'Nunito';

  static const logo = TextStyle(
    fontFamily: _baloo,
    fontWeight: FontWeight.w800,
    fontSize: 34,
    color: AppColors.textPrimary,
    height: 1.1,
  );

  static const h1 = TextStyle(
    fontFamily: _baloo,
    fontWeight: FontWeight.w800,
    fontSize: 28,
    color: AppColors.textPrimary,
    height: 1.15,
  );

  static const h2 = TextStyle(
    fontFamily: _baloo,
    fontWeight: FontWeight.w700,
    fontSize: 22,
    color: AppColors.textPrimary,
  );

  static const h3 = TextStyle(
    fontFamily: _baloo,
    fontWeight: FontWeight.w700,
    fontSize: 18,
    color: AppColors.textPrimary,
  );

  static const cardTitle = TextStyle(
    fontFamily: _baloo,
    fontWeight: FontWeight.w700,
    fontSize: 17,
    color: AppColors.textPrimary,
  );

  static const buttonLabel = TextStyle(
    fontFamily: _baloo,
    fontWeight: FontWeight.w700,
    fontSize: 19,
    color: Colors.white,
  );

  static const body = TextStyle(
    fontFamily: _nunito,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    color: AppColors.textSecondary,
  );

  static const bodySmall = TextStyle(
    fontFamily: _nunito,
    fontWeight: FontWeight.w400,
    fontSize: 13,
    color: AppColors.textMuted,
  );

  static const bodySmallBold = TextStyle(
    fontFamily: _nunito,
    fontWeight: FontWeight.w700,
    fontSize: 12.5,
    color: Colors.white,
  );

  static const link = TextStyle(
    fontFamily: _nunito,
    fontWeight: FontWeight.w700,
    fontSize: 15,
    color: AppColors.textPrimary,
    decoration: TextDecoration.underline,
  );

  static const questionText = TextStyle(
    fontFamily: _baloo,
    fontWeight: FontWeight.w600,
    fontSize: 22,
    color: AppColors.gameTextOnDark,
  );

  static const answerText = TextStyle(
    fontFamily: _nunito,
    fontWeight: FontWeight.w700,
    fontSize: 16,
    color: AppColors.gameTextOnDark,
  );
}
