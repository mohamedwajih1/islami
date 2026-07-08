import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';

class AppTheme {
  static ThemeData appTheme = ThemeData(
    textTheme: TextTheme(),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.white,
      showUnselectedLabels: false,
      showSelectedLabels: true,
      backgroundColor: AppColors.gold,
      unselectedIconTheme: IconThemeData(color: AppColors.black),
  selectedLabelStyle: TextStyle(fontWeight:.bold,fontSize: 14,),
      selectedIconTheme: IconThemeData(color: AppColors.white, size: 21),
    ),
    scaffoldBackgroundColor: AppColors.black,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 24,
        color: AppColors.gold,
        fontWeight: FontWeight.bold,
      ),
      backgroundColor: AppColors.black,
    ),
    colorScheme: .fromSeed(
      seedColor: AppColors.black,
      primary: AppColors.black,
      secondary: AppColors.gold,
    ),
  );
}
