import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_style.dart';
import '../custom_button.dart';

// Generic dialog shell: header title + scrollable content + Cancel/Positive footer buttons.
class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    required this.title,
    required this.children,
    this.positiveBtnTitle = 'OK',
    this.cancelBtnTitle = 'Cancel',
    this.onPositivePressed,
    this.onCancelPressed,
    this.showCancelButton = true,
  });

  final String title;
  final List<Widget> children;
  final String positiveBtnTitle;
  final String cancelBtnTitle;
  final VoidCallback? onPositivePressed;
  final VoidCallback? onCancelPressed;
  final bool showCancelButton;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      child: IntrinsicWidth(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              color: AppColors.primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text(title, style: AppTextStyle.textStyleSmallBold.copyWith(color: AppColors.whiteColor)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(mainAxisSize: MainAxisSize.min, children: children),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (showCancelButton)
                    CustomButton(
                      title: cancelBtnTitle,
                      color: AppColors.greyColor300,
                      textColor: AppColors.blackColor,
                      onPressed: onCancelPressed ?? () => Navigator.of(context).pop(),
                    ),
                  if (showCancelButton) const SizedBox(width: 8),
                  CustomButton(title: positiveBtnTitle, onPressed: onPositivePressed),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<Widget> children,
    String positiveBtnTitle = 'OK',
    String cancelBtnTitle = 'Cancel',
    VoidCallback? onPositivePressed,
    VoidCallback? onCancelPressed,
    bool showCancelButton = true,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => CustomDialog(
        title: title,
        positiveBtnTitle: positiveBtnTitle,
        cancelBtnTitle: cancelBtnTitle,
        onPositivePressed: onPositivePressed,
        onCancelPressed: onCancelPressed,
        showCancelButton: showCancelButton,
        children: children,
      ),
    );
  }
}
