import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.purple50,
    colorScheme: ColorScheme.light(
      primary: AppColors.purple500,
      secondary: AppColors.purple400,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.purple500,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.purple900,
    colorScheme: ColorScheme.dark(
      primary: AppColors.purple300,
      secondary: AppColors.purple400,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.purple800,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );
}
