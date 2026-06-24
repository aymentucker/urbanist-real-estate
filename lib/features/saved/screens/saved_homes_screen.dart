import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/property_model.dart';
import '../../../providers/favorite_provider.dart';
import '../../../providers/property_provider.dart';
import '../../filters/widgets/saved_filter_bottom_sheet.dart';
import '../../map/widgets/map_control_buttons.dart';
import '../../map/widgets/map_price_marker.dart';
import '../../map/widgets/mock_map_background.dart';
import '../../search/widgets/property_card.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../widgets/saved_tabs.dart';

class SavedHomesScreen extends StatefulWidget {
  const SavedHomesScreen({super.key});

  @override
  State<SavedHomesScreen> createState() => _SavedHomesScreenState();
}

class _SavedHomesScreenState extends State<SavedHomesScreen> {
  int tabIndex = 0;
  bool mapMode = false;

  void _showFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(.55),
      builder: (_) => const SavedFilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final propertyProvider = context.watch<PropertyProvider>();
    final favoriteProvider = context.watch<FavoriteProvider>();
    final saved = propertyProvider.properties
        .where((property) => favoriteProvider.favoriteIds.isEmpty || favoriteProvider.isFavorite(property.id))
        .toList();

    return AppScaffold(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [Color(0xFFFFC1AC), Color(0xFFFFF0A7), Color(0xFFF5F5F3)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SavedTabs(index: tabIndex, onChanged: (value) => setState(() => tabIndex = value)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _showFilters,
                      child: Row(
                        children: [
                          Text(mapMode ? 'All listings' : 'All listings, Recently added', style: AppTextStyles.body.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.w700)),
                          const SizedBox(width: 8),
                          const Icon(FontAwesomeIcons.chevronDown, size: 12),
                        ],
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => setState(() => mapMode = !mapMode),
                      child: Row(
                        children: [
                          Icon(mapMode ? FontAwesomeIcons.list : FontAwesomeIcons.map, size: 16),
                          const SizedBox(width: 8),
                          Text(mapMode ? 'LIST' : 'MAP', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: mapMode
                    ? _SavedMap(properties: saved)
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 112),
                        itemCount: saved.length,
                        itemBuilder: (context, index) => PropertyCard(property: saved[index]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SavedMap extends StatelessWidget {
  const _SavedMap({required this.properties});

  final List<PropertyModel> properties;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: MockMapBackground()),
        ...properties.map((property) {
          return Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    Positioned(
                      left: property.mapPosition.dx * constraints.maxWidth - 42,
                      top: property.mapPosition.dy * constraints.maxHeight - 26,
                      child: MapPriceMarker(price: property.price, onTap: () {}),
                    ),
                  ],
                );
              },
            ),
          );
        }),
        const Positioned(right: 20, bottom: 106, child: MapControlButtons()),
      ],
    );
  }
}
