import 'package:flutter/material.dart';

import 'AppColors.dart';
import 'AppTextStyles.dart';

abstract final class AppTheme{
  static  ThemeData lightTheme=ThemeData(
      primaryColor: AppColors.white,
      scaffoldBackgroundColor: AppColors.white,
      colorScheme: ColorScheme.fromSeed(
        secondary: AppColors.black,
        seedColor: AppColors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        centerTitle: true,
      ),

      textTheme: TextTheme(
        headlineLarge: AppTextStyles.black24W500Mediam,
        headlineMedium: AppTextStyles.black20W500Mediam,
        displayLarge: AppTextStyles.black24W700Mediam,
        displayMedium: AppTextStyles.black20W700Mediam,
        bodySmall: AppTextStyles.grey12W500Mediam,
      ),
      tabBarTheme: TabBarThemeData(
          labelStyle:AppTextStyles.black16W700Mediam ,
          unselectedLabelStyle:  AppTextStyles.black14W500Mediam,
          indicatorColor: AppColors.black
      )
  );




  static ThemeData darkTheme=ThemeData(
      primaryColor: AppColors.black,
      scaffoldBackgroundColor: AppColors.black,
      colorScheme: ColorScheme.fromSeed(
        secondary: AppColors.white,
        seedColor: AppColors.black,
      ),
      appBarTheme: AppBarTheme(
        titleTextStyle: AppTextStyles.white20W500Mediam,
        backgroundColor: AppColors.black,
        centerTitle: true,
        iconTheme:IconThemeData(color: AppColors.white)
      ),

      textTheme: TextTheme(
        headlineLarge: AppTextStyles.white24W500Mediam,
        headlineMedium: AppTextStyles.white20W500Mediam,
        displayLarge: AppTextStyles.white24W700Mediam,
        displayMedium: AppTextStyles.white20W700Mediam,
        bodySmall: AppTextStyles.grey12W500Mediam,
      ),
      tabBarTheme: TabBarThemeData(
          labelStyle:AppTextStyles.white16W700Mediam ,
          unselectedLabelStyle:  AppTextStyles.white14W500Mediam,
          indicatorColor: AppColors.white
      )
  );
}