import 'package:fluttertoast/fluttertoast.dart';
import '../utils/app_colors.dart';

class CustomToast {
  CustomToast._();

  static void show(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.toastMessageColor,
      textColor: AppColors.whiteColor,
      fontSize: 14,
    );
  }
}
