import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/utils/app_colors.dart';
import '../core/utils/app_text_style.dart';

// App-wide singleton, registered before runApp. Currently builds the theme;
// grow this with other app-wide startup state as needed.
class AppBootstrapService extends GetxService {
  Future<AppBootstrapService> init() async {
    return this;
  }

  ThemeMode getThemeMode() => ThemeMode.light;

  ThemeData getLightTheme() {
    return ThemeData(
      primaryColor: AppColors.primaryColor,
      scaffoldBackgroundColor: AppColors.scaffoldColor,
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryColor,
        secondary: AppColors.accentColor,
      ),
      appBarTheme: AppBarTheme(color: AppColors.primaryColor),
      dividerColor: AppColors.dividerColor,
      fontFamily: AppTextStyle.customFontFamily,
    );
  }

  ThemeData getDarkTheme() {
    return ThemeData.dark().copyWith(
      primaryColor: AppColors.primaryColor,
      colorScheme: ColorScheme.dark(
        primary: AppColors.primaryColor,
        secondary: AppColors.accentColor,
      ),
    );
  }
}
