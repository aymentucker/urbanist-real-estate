import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../filters/widgets/price_range_bottom_sheet.dart';
import '../../filters/widgets/property_type_bottom_sheet.dart';
import '../../filters/widgets/rooms_bottom_sheet.dart';
import '../../filters/widgets/saved_filter_bottom_sheet.dart';
import 'filter_chip_button.dart';

class SearchFilterBar extends StatelessWidget {
  const SearchFilterBar({super.key});

  void _showSheet(BuildContext context, Widget child) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(.55),
      builder: (_) => child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          FilterChipButton(
            label: 'Filter',
            icon: FontAwesomeIcons.sliders,
            active: true,
            onTap: () => _showSheet(context, const SavedFilterBottomSheet()),
          ),
          const SizedBox(width: 10),
          FilterChipButton(
            label: 'Price',
            onTap: () => _showSheet(context, const PriceRangeBottomSheet()),
          ),
          const SizedBox(width: 10),
          FilterChipButton(
            label: 'Rooms',
            onTap: () => _showSheet(context, const RoomsBottomSheet()),
          ),
          const SizedBox(width: 10),
          FilterChipButton(
            label: 'Builder Pro',
            onTap: () => _showSheet(context, const PropertyTypeBottomSheet()),
          ),
        ],
      ),
    );
  }
}
