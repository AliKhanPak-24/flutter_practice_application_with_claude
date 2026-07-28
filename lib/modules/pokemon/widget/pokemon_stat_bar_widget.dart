import 'package:flutter/material.dart';
import '../../../core/extensions/string_extensions.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_text_style.dart';

class PokemonStatBarWidget extends StatelessWidget {
  const PokemonStatBarWidget({super.key, required this.label, required this.value, this.maxValue = 255});

  final String label;
  final int value;
  final int maxValue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(label.toCapitalized(), style: AppTextStyle.textStyleXSmall)),
          SizedBox(width: 32, child: Text('$value', style: AppTextStyle.textStyleXSmall, textAlign: TextAlign.right)),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (value / maxValue).clamp(0, 1).toDouble(),
                minHeight: 8,
                backgroundColor: AppColors.greyColor300,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
