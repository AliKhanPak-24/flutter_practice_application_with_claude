import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.text, this.size, this.color, this.weight});

  final String text;
  final double? size;
  final Color? color;
  final FontWeight? weight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: size ?? 16, color: color ?? AppColors.blackColor, fontWeight: weight ?? FontWeight.normal),
    );
  }
}

class CustomRichText extends StatelessWidget {
  const CustomRichText({super.key, this.text, this.textStyle, required this.children, this.textAlign = TextAlign.start});

  final String? text;
  final TextStyle? textStyle;
  final List<TextSpan> children;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      text: TextSpan(
        text: text,
        style: textStyle ?? AppTextStyle.textStyleMediumNormal,
        children: children,
      ),
    );
  }
}
