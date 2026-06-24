import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/property_provider.dart';
import '../../shared/widgets/app_bottom_sheet_container.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/sheet_close_button.dart';
import '../../shared/widgets/sheet_handle.dart';

class SortBottomSheet extends StatelessWidget {
  const SortBottomSheet({super.key});

  static const List<String> options = [
    '1245 results',
    'Newest',
    'Lowest Price',
    'Highest price',
    'Open Houses date',
    'Price reduced',
    'Largest square foot',
    'Photo count',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PropertyProvider>();
    return AppBottomSheetContainer(
      heightFactor: .62,
      child: Column(
        children: [
          const SheetHandle(),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('1245 results',
                  style: AppTextStyles.heading.copyWith(fontSize: 24)),
              const Spacer(),
              const SheetCloseButton(),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: options.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final option = options[index];
                final isSelected = provider.filter.sortBy == option ||
                    index == 0 && provider.filter.sortBy == 'Relevance';
                return _RadioOption(
                  label: option,
                  selected: isSelected,
                  onTap: () => provider.updateSort(option),
                );
              },
            ),
          ),
          PrimaryButton(
              label: 'Apply', onPressed: () => Navigator.of(context).pop()),
        ],
      ),
    );
  }
}

class _RadioOption extends StatelessWidget {
  const _RadioOption(
      {required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 52,
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.body.copyWith(
                  color:
                      selected ? AppColors.textPrimary : AppColors.textTertiary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              width: 24,
              height: 24,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: selected
                        ? AppColors.yellow
                        : AppColors.textTertiary.withOpacity(.5),
                    width: 2),
              ),
              child: selected
                  ? Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.accentGradient,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
