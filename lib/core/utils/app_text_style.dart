import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_colors.dart';

// Preset text styles layered on top of the active theme's TextTheme.
class AppTextStyle {
  AppTextStyle._();

  static const double _largeFontSize = 18;
  static const double _mediumFontSize = 16;
  static const double _smallFontSize = 14;
  static const double _extraSmallFontSize = 11;
  static const String customFontFamily = 'Verdana';

  static TextStyle get textStyleLargeBold => Get.theme.textTheme.headlineSmall!.merge(
      const TextStyle(fontWeight: FontWeight.bold, fontSize: _largeFontSize, fontFamily: customFontFamily));

  static TextStyle get textStyleLargeNormal => Get.theme.textTheme.headlineSmall!
      .merge(const TextStyle(fontSize: _largeFontSize, fontFamily: customFontFamily));

  static TextStyle get textStyleMediumBold => Get.theme.textTheme.headlineSmall!.merge(TextStyle(
      fontWeight: FontWeight.bold,
      color: AppColors.blackColor,
      fontSize: _mediumFontSize,
      fontFamily: customFontFamily));

  static TextStyle get textStyleMediumNormal => Get.theme.textTheme.headlineSmall!.merge(TextStyle(
      color: AppColors.blackColor, fontSize: _mediumFontSize, fontFamily: customFontFamily));

  static TextStyle get textStyleSmallBold => Get.theme.textTheme.headlineSmall!.merge(TextStyle(
      fontWeight: FontWeight.bold,
      color: AppColors.blackColor,
      fontSize: _smallFontSize,
      fontFamily: customFontFamily));

  static TextStyle get textStyleSmallNormal => Get.theme.textTheme.headlineSmall!.merge(TextStyle(
      color: AppColors.blackColor, fontSize: _smallFontSize, fontFamily: customFontFamily));

  static TextStyle get textStyleXSmall => Get.theme.textTheme.bodySmall!.merge(TextStyle(
      color: AppColors.blackColor, fontSize: _extraSmallFontSize, fontFamily: customFontFamily));

  static TextStyle get textStyleXSmallNormal => Get.theme.textTheme.headlineSmall!.merge(TextStyle(
      color: AppColors.blackColor, fontSize: _extraSmallFontSize, fontFamily: customFontFamily));
}
