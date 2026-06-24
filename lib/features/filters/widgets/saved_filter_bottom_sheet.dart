import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/property_provider.dart';
import '../../shared/widgets/app_bottom_sheet_container.dart';
import '../../shared/widgets/app_switch.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/sheet_close_button.dart';
import '../../shared/widgets/sheet_handle.dart';

class SavedFilterBottomSheet extends StatefulWidget {
  const SavedFilterBottomSheet({super.key});

  @override
  State<SavedFilterBottomSheet> createState() => _SavedFilterBottomSheetState();
}

class _SavedFilterBottomSheetState extends State<SavedFilterBottomSheet> {
  String selectedSort = 'Recently added';
  bool forSale = true;
  bool forRent = true;
  bool pending = true;

  static const sorts = [
    'Recently added',
    'Newest listings',
    'Price: Low to high',
    'Price: High to low',
    'Price reduced',
    'Largest sqft',
  ];

  @override
  void initState() {
    super.initState();
    final filter = context.read<PropertyProvider>().filter;
    selectedSort = filter.sortBy == 'Relevance' ? 'Recently added' : filter.sortBy;
    forSale = filter.forSale;
    forRent = filter.forRent;
    pending = filter.pending;
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheetContainer(
      heightFactor: .67,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SheetHandle(),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Filters', style: AppTextStyles.heading.copyWith(fontSize: 24)),
              const Spacer(),
              const SheetCloseButton(),
            ],
          ),
          const SizedBox(height: 16),
          Text('Sort by', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ...sorts.map((sort) => _SortRow(
                label: sort,
                selected: selectedSort == sort,
                onTap: () => setState(() => selectedSort = sort),
              )),
          const SizedBox(height: 10),
          Text('Filter by', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          _SwitchRow(label: 'For sale', value: forSale, onChanged: (value) => setState(() => forSale = value)),
          _SwitchRow(label: 'For rent', value: forRent, onChanged: (value) => setState(() => forRent = value)),
          _SwitchRow(label: 'Pending / Contingent', value: pending, onChanged: (value) => setState(() => pending = value), showInfo: true),
          const Spacer(),
          PrimaryButton(
            label: 'Apply',
            onPressed: () {
              context.read<PropertyProvider>().updateSavedFilters(
                    sortBy: selectedSort,
                    forSale: forSale,
                    forRent: forRent,
                    pending: pending,
                  );
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}

class _SortRow extends StatelessWidget {
  const _SortRow({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 42,
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.body.copyWith(
                  color: selected ? AppColors.textPrimary : AppColors.textTertiary,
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
                border: Border.all(color: selected ? AppColors.yellow : AppColors.textTertiary.withOpacity(.45), width: 2),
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

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({required this.label, required this.value, required this.onChanged, this.showInfo = false});

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showInfo;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: Row(
        children: [
          Text(label, style: AppTextStyles.body.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
          if (showInfo) ...[
            const SizedBox(width: 6),
            const Icon(Icons.info_outline, size: 15, color: AppColors.textSecondary),
          ],
          const Spacer(),
          AppSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}
