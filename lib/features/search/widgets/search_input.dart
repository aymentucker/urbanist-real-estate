import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class SearchInput extends StatelessWidget {
  const SearchInput({super.key, this.trailingIcon, this.onTrailingTap});

  final IconData? trailingIcon;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: AppColors.glassGradient,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(.7)),
            ),
            child: Row(
              children: [
                const Icon(FontAwesomeIcons.magnifyingGlass, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 12),
                Text(
                  'New York, NY',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (trailingIcon != null) ...[
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onTrailingTap,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                gradient: AppColors.glassGradient,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(.7)),
              ),
              child: Icon(trailingIcon, size: 18, color: AppColors.textPrimary),
            ),
          ),
        ],
      ],
    );
  }
}
