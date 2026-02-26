import 'package:flutter/material.dart';
import 'package:stylish_app/core/theme/app_colors.dart';

import 'font_weight_helper.dart';

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    const double baseWidth = 375;

    final double scale = (width / baseWidth).clamp(0.85, 1.3);

    return ThemeData(
      useMaterial3: true,
      fontFamily: "Montserrat",

      scaffoldBackgroundColor: Colors.white,
      primaryColor: AppColors.primary,

      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20 * scale,
          fontWeight: FontWeightHelper.semiBold,
          color: AppColors.primary,
        ),
      ),

      textTheme: TextTheme(
        labelLarge: TextStyle(
          fontSize: 18 * scale,
          fontWeight: FontWeightHelper.semiBold,
          color: AppColors.primary,
        ),

        titleLarge: TextStyle(
          fontSize: 22 * scale,
          fontWeight: FontWeightHelper.bold,
          color: AppColors.primary,
        ),

        bodyMedium: TextStyle(
          fontSize: 14 * scale,
          fontWeight: FontWeightHelper.semiBold,
          color: AppColors.gray,
        ),
        displayMedium: TextStyle(
          fontSize: 24 * scale,
          fontWeight: FontWeightHelper.extraBold,
          color: AppColors.primary,
        ),
        displayLarge: TextStyle(
          fontSize: 36 * scale,
          fontWeight: FontWeightHelper.bold,
          color: AppColors.primary,
        ),
        bodySmall: TextStyle(
          fontSize: 12 * scale,
          fontWeight: FontWeightHelper.medium,
          color: AppColors.darkGray,
        ),
        labelSmall: TextStyle(
          fontSize: 12 * scale,
          fontWeight: FontWeightHelper.regular,
          color: AppColors.pinkRed,
        ),
      ),
    );
  }
}
