import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/property_provider.dart';
import '../../shared/widgets/app_bottom_sheet_container.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/sheet_close_button.dart';
import '../../shared/widgets/sheet_handle.dart';

class RoomsBottomSheet extends StatefulWidget {
  const RoomsBottomSheet({super.key});

  @override
  State<RoomsBottomSheet> createState() => _RoomsBottomSheetState();
}

class _RoomsBottomSheetState extends State<RoomsBottomSheet> {
  int? bedroomsMin;
  int? bathroomsMin;

  @override
  void initState() {
    super.initState();
    final filter = context.read<PropertyProvider>().filter;
    bedroomsMin = filter.minBeds;
    bathroomsMin = filter.minBaths;
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheetContainer(
      heightFactor: .42,
      child: Column(
        children: [
          const SheetHandle(),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Rooms',
                  style: AppTextStyles.heading.copyWith(fontSize: 24)),
              const Spacer(),
              const SheetCloseButton(),
            ],
          ),
          const SizedBox(height: 18),
          _RoomSelector(
            label: 'Bedrooms',
            value: bedroomsMin,
            onChanged: (value) => setState(() => bedroomsMin = value),
          ),
          const SizedBox(height: 18),
          _RoomSelector(
            label: 'Bathrooms',
            value: bathroomsMin,
            onChanged: (value) => setState(() => bathroomsMin = value),
          ),
          const Spacer(),
          PrimaryButton(
            label: 'See 4,671 homes',
            onPressed: () {
              context
                  .read<PropertyProvider>()
                  .updateRooms(minBeds: bedroomsMin, minBaths: bathroomsMin);
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}

class _RoomSelector extends StatelessWidget {
  const _RoomSelector(
      {required this.label, required this.value, required this.onChanged});

  final String label;
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
                child: _DropdownBox(
                    value: value, hint: 'No min', onChanged: onChanged)),
            const SizedBox(width: 14),
            Expanded(
                child: _DropdownBox(
                    value: null, hint: 'No max', onChanged: (_) {})),
          ],
        ),
      ],
    );
  }
}

class _DropdownBox extends StatelessWidget {
  const _DropdownBox(
      {required this.value, required this.hint, required this.onChanged});

  final int? value;
  final String hint;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int?>(
      onSelected: onChanged,
      itemBuilder: (_) => [
        const PopupMenuItem<int?>(value: null, child: Text('No min')),
        ...List.generate(
            6,
            (index) => PopupMenuItem<int?>(
                value: index + 1, child: Text('${index + 1}+'))),
      ],
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(.03),
                blurRadius: 16,
                offset: const Offset(0, 8))
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                value == null ? hint : '$value+',
                style: AppTextStyles.caption
                    .copyWith(fontSize: 15, color: AppColors.textPrimary),
              ),
            ),
            const Icon(FontAwesomeIcons.caretDown, size: 13),
          ],
        ),
      ),
    );
  }
}
