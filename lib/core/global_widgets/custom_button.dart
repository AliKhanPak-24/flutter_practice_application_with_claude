import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    this.onPressed,
    this.color,
    this.textColor,
    this.width,
    this.height,
    this.radius = 5.0,
    this.titleTextStyle,
    this.prefixIcon,
  });

  final String title;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? textColor;
  final double? width;
  final double? height;
  final double radius;
  final TextStyle? titleTextStyle;
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    final label = Text(
      title,
      style: titleTextStyle ?? AppTextStyle.textStyleSmallBold.copyWith(color: textColor ?? AppColors.whiteColor),
    );

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? AppColors.primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
        ),
        child: prefixIcon == null
            ? label
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [prefixIcon!, const SizedBox(width: 8), label],
              ),
      ),
    );
  }
}
