import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../providers/navigation_provider.dart';
import '../../../providers/property_provider.dart';
import '../../search/widgets/property_card.dart';
import '../../search/widgets/search_filter_bar.dart';
import '../../search/widgets/search_input.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../widgets/map_control_buttons.dart';
import '../widgets/map_price_marker.dart';
import '../widgets/mock_map_background.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PropertyProvider>();
    final selected = provider.selectedMapProperty;

    return AppScaffold(
      child: Stack(
        children: [
          const Positioned.fill(child: MockMapBackground()),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: SearchInput(
                    trailingIcon: FontAwesomeIcons.list,
                    onTrailingTap: () => context.read<NavigationProvider>().animateToIndex(0),
                  ),
                ),
                const SizedBox(height: 16),
                const SearchFilterBar(),
              ],
            ),
          ),
          ...provider.properties.map((property) {
            return Positioned.fill(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final dx = property.mapPosition.dx * constraints.maxWidth;
                  final dy = property.mapPosition.dy * constraints.maxHeight;
                  return Stack(
                    children: [
                      Positioned(
                        left: dx - 42,
                        top: dy - 28,
                        child: MapPriceMarker(
                          price: property.price,
                          active: selected?.id == property.id,
                          onTap: () => provider.selectMapProperty(property.id),
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          }),
          const Positioned(
            right: 20,
            bottom: 128,
            child: MapControlButtons(),
          ),
          if (selected != null)
            Positioned(
              left: 20,
              right: 20,
              bottom: 104,
              child: PropertyCard(property: selected, compact: true),
            ),
        ],
      ),
    );
  }
}
