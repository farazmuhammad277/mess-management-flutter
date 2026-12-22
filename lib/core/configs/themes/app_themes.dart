import 'package:flutter/material.dart';
import 'package:mess_managament/core/configs/themes/app_colors.dart';

class AppThemes {
static final appTheme=ThemeData(
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.secondBackground,
  hoverColor: Colors.green,
  brightness: Brightness.dark,
  fontFamily: 'CircularStd',
snackBarTheme: SnackBarThemeData(
  backgroundColor: AppColors.secondBackground,
  contentTextStyle: TextStyle(color: Colors.white),

),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.secondBackground,

    hintStyle: const TextStyle(
      color: Color(0xffA7A7A7),
      fontWeight: FontWeight.w400,
    ),
    contentPadding: const EdgeInsets.all(16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide.none,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      elevation: 0,
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
    ),
  ),
);
}



