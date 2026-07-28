import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_colors.dart';
import 'app_logs.dart';

// Static GetX-snackbar helpers for success/error/alert feedback.
class Message {
  Message._();

  static void successSnackBar({String title = 'Success', String? message}) {
    if (Get.isSnackbarOpen) return;
    App.log('[$title] $message');
    Get.showSnackbar(GetSnackBar(
      titleText: Text(title, style: Get.textTheme.titleMedium?.apply(color: AppColors.whiteColor)),
      messageText: Text(message ?? '', style: Get.textTheme.bodySmall?.apply(color: AppColors.whiteColor)),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primaryColor,
      icon: Icon(Icons.check_circle_outline, color: AppColors.whiteColor),
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 8,
      duration: const Duration(seconds: 2),
    ));
  }

  static void errorSnackBar({String title = 'Error', String? message}) {
    if (Get.isSnackbarOpen) return;
    App.log('[$title] $message', isError: true);
    Get.showSnackbar(GetSnackBar(
      titleText: Text(title, style: Get.textTheme.titleMedium?.apply(color: AppColors.whiteColor)),
      messageText: Text(message ?? '', style: Get.textTheme.bodySmall?.apply(color: AppColors.whiteColor), maxLines: 2),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.redAccent,
      icon: Icon(Icons.remove_circle_outline, color: AppColors.whiteColor),
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 8,
      duration: const Duration(seconds: 3),
    ));
  }

  static void alertSnackBar({String title = 'Alert', String? message}) {
    if (Get.isSnackbarOpen) return;
    App.log('[$title] $message', isError: true);
    Get.showSnackbar(GetSnackBar(
      titleText: Text(title, style: Get.textTheme.titleMedium?.apply(color: AppColors.whiteColor)),
      messageText: Text(message ?? '', style: Get.textTheme.bodySmall?.apply(color: AppColors.whiteColor)),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue,
      icon: Icon(Icons.add_alert_outlined, color: AppColors.whiteColor),
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 8,
      duration: const Duration(seconds: 2),
    ));
  }

  static void closeSnackBar() {
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
  }
}
