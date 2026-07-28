import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key, this.appName = 'Pokemon App'});

  final String appName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: double.infinity, height: 1, color: AppColors.greyColor300),
          const SizedBox(height: 12),
          Text(
            'Copyright © ${DateTime.now().year} $appName. All rights reserved.',
            style: AppTextStyle.textStyleXSmall,
          ),
        ],
      ),
    );
  }
}
