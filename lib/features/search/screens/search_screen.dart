import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/navigation_provider.dart';
import '../../../providers/property_provider.dart';
import '../../filters/widgets/sort_bottom_sheet.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../widgets/property_card.dart';
import '../widgets/search_filter_bar.dart';
import '../widgets/search_input.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  void _showSort(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(.55),
      builder: (_) => const SortBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PropertyProvider>();
    final properties = provider.filteredProperties;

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
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: SearchInput(
                    trailingIcon: FontAwesomeIcons.map,
                    onTrailingTap: () =>
                        context.read<NavigationProvider>().animateToIndex(3),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 18)),
              const SliverToBoxAdapter(child: SearchFilterBar()),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
                  child: Row(
                    children: [
                      Text('1245 results',
                          style: AppTextStyles.body.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text('Save search',
                          style: AppTextStyles.caption.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(width: 18),
                      GestureDetector(
                        onTap: () => _showSort(context),
                        child: Row(
                          children: [
                            Text(
                                provider.filter.sortBy == 'Relevance'
                                    ? 'Relevance'
                                    : provider.filter.sortBy,
                                style: AppTextStyles.caption.copyWith(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w800)),
                            const SizedBox(width: 6),
                            const Icon(FontAwesomeIcons.chevronDown, size: 12),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 112),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) =>
                        PropertyCard(property: properties[index]),
                    childCount: properties.length,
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
