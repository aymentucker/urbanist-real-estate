import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/property_provider.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/glass_icon_button.dart';
import '../widgets/latest_property_card.dart';
import '../widgets/recent_search_tile.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PropertyProvider>();
    final featured = provider.properties.firstWhere((property) => property.isPromoted);

    return AppScaffold(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [Color(0xFFFFFFFF), Color(0xFFF7F7F5), Color(0xFFFFF2C0)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                  child: Row(
                    children: [
                      Expanded(child: Text('Discover', style: AppTextStyles.heading)),
                      GlassIconButton(icon: FontAwesomeIcons.bell, iconSize: 17, onTap: () {}),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
                  child: Text('Latest Updates', style: AppTextStyles.heading.copyWith(fontSize: 28)),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: LatestPropertyCard(property: featured),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
                  child: Text('Recent Searches', style: AppTextStyles.subheading),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 112),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => RecentSearchTile(search: provider.recentSearches[index]),
                    childCount: provider.recentSearches.length,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
