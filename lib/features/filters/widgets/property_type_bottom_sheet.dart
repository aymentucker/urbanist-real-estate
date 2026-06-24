import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/property_model.dart';
import '../../../providers/property_provider.dart';
import '../../shared/widgets/app_bottom_sheet_container.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/sheet_close_button.dart';
import '../../shared/widgets/sheet_handle.dart';

class PropertyTypeBottomSheet extends StatefulWidget {
  const PropertyTypeBottomSheet({super.key});

  @override
  State<PropertyTypeBottomSheet> createState() => _PropertyTypeBottomSheetState();
}

class _PropertyTypeBottomSheetState extends State<PropertyTypeBottomSheet> {
  late String selected;

  final Map<PropertyType, IconData> icons = const {
    PropertyType.house: FontAwesomeIcons.house,
    PropertyType.condo: FontAwesomeIcons.building,
    PropertyType.townhome: FontAwesomeIcons.warehouse,
    PropertyType.multiFamily: FontAwesomeIcons.city,
    PropertyType.mobile: FontAwesomeIcons.truck,
    PropertyType.farm: FontAwesomeIcons.tractor,
    PropertyType.land: FontAwesomeIcons.chartArea,
    PropertyType.coOp: FontAwesomeIcons.tableCellsLarge,
    PropertyType.condop: FontAwesomeIcons.buildingUser,
  };

  @override
  void initState() {
    super.initState();
    selected = context.read<PropertyProvider>().filter.propertyType;
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheetContainer(
      heightFactor: .57,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SheetHandle(),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Property type', style: AppTextStyles.heading.copyWith(fontSize: 23)),
              const Spacer(),
              const SheetCloseButton(),
            ],
          ),
          const SizedBox(height: 18),
          Expanded(
            child: GridView.count(
              padding: EdgeInsets.zero,
              crossAxisCount: 3,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.14,
              children: PropertyType.values.map((type) {
                final active = selected == type.label;
                return GestureDetector(
                  onTap: () => setState(() => selected = type.label),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      gradient: active ? AppColors.softAccentGradient : null,
                      color: active ? null : Colors.white.withOpacity(.72),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(.03), blurRadius: 14, offset: const Offset(0, 8)),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icons[type], size: 22, color: AppColors.textPrimary),
                        const SizedBox(height: 10),
                        Text(type.label, textAlign: TextAlign.center, style: AppTextStyles.caption.copyWith(fontSize: 15, color: AppColors.textPrimary)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          PrimaryButton(
            label: 'See 4,671 homes',
            onPressed: () {
              context.read<PropertyProvider>().updatePropertyType(selected);
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
