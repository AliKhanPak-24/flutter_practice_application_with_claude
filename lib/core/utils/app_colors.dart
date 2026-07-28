import 'package:flutter/material.dart';
import 'parse_color.dart';

// Starter palette. Add named colors here as the app's design system grows.
class AppColors {
  AppColors._();

  static Color get primaryColor => parseColor('#333F4B');
  static Color get accentColor => parseColor('#0066CC');
  static Color get scaffoldColor => Colors.white;
  static Color get whiteColor => Colors.white;
  static const Color blackColor = Colors.black87;
  static const Color transparentColor = Colors.transparent;
  static const Color redColor = Colors.red;
  static const Color greenColor = Colors.green;
  static Color get greyColor300 => parseColor('#D3D3D3');
  static Color get greyColor600 => parseColor('#757575');
  static Color get dividerColor => parseColor('#E0E0E0');
  static Color get toastMessageColor => parseColor('#424242');
}
