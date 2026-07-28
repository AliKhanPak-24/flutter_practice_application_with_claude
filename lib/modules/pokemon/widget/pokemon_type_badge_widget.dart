import 'package:flutter/material.dart';
import '../../../core/extensions/string_extensions.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_text_style.dart';

// Small pill-shaped label, used for both Pokemon types and abilities.
class PokemonTypeBadgeWidget extends StatelessWidget {
  const PokemonTypeBadgeWidget({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label.toCapitalized(),
        style: AppTextStyle.textStyleXSmall.copyWith(color: AppColors.whiteColor, fontWeight: FontWeight.bold),
      ),
    );
  }
}
