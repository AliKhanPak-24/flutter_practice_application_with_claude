import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomContainerWidget extends StatelessWidget {
  const CustomContainerWidget({
    super.key,
    required this.child,
    this.height,
    this.width,
    this.color,
    this.borderRadius = 8.0,
    this.borderWidth,
    this.borderColor,
    this.padding = const EdgeInsets.all(16.0),
    this.margin,
  });

  final Widget child;
  final double? height;
  final double? width;
  final Color? color;
  final double borderRadius;
  final double? borderWidth;
  final Color? borderColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: color,
        border: Border.all(width: borderWidth ?? 1, color: borderColor ?? AppColors.greyColor600),
      ),
      child: child,
    );
  }
}
