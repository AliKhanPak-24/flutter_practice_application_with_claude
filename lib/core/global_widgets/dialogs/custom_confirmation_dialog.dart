import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_style.dart';
import '../custom_button.dart';

// Generic confirm/alert dialog: a message with OK (+ optional Cancel).
class CustomConfirmationDialog extends StatelessWidget {
  const CustomConfirmationDialog({
    super.key,
    required this.message,
    this.isErrorDialog = false,
    this.okBtnOnPressed,
    this.cancelBtnOnPressed,
  });

  final String message;
  final bool isErrorDialog;
  final VoidCallback? okBtnOnPressed;
  final VoidCallback? cancelBtnOnPressed;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, style: AppTextStyle.textStyleSmallNormal, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!isErrorDialog)
                  CustomButton(
                    title: 'Cancel',
                    color: AppColors.greyColor300,
                    textColor: AppColors.blackColor,
                    onPressed: cancelBtnOnPressed ?? () => Navigator.of(context).pop(),
                  ),
                if (!isErrorDialog) const SizedBox(width: 8),
                CustomButton(title: 'OK', onPressed: okBtnOnPressed ?? () => Navigator.of(context).pop()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> show(
    BuildContext context, {
    required String message,
    bool isErrorDialog = false,
    VoidCallback? okBtnOnPressed,
    VoidCallback? cancelBtnOnPressed,
  }) {
    return showDialog(
      context: context,
      builder: (_) => CustomConfirmationDialog(
        message: message,
        isErrorDialog: isErrorDialog,
        okBtnOnPressed: okBtnOnPressed,
        cancelBtnOnPressed: cancelBtnOnPressed,
      ),
    );
  }
}
