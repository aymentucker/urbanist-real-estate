import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/property_model.dart';
import '../../../providers/favorite_provider.dart';
import '../../../providers/property_provider.dart';
import '../../search/widgets/property_status_badge.dart';
import '../../shared/widgets/glass_icon_button.dart';
import '../../shared/widgets/primary_button.dart';

class PropertyDetailsScreen extends StatelessWidget {
  const PropertyDetailsScreen({super.key, required this.propertyId});

  final String propertyId;

  @override
  Widget build(BuildContext context) {
    final property = context.watch<PropertyProvider>().propertyById(propertyId);
    final favoriteProvider = context.watch<FavoriteProvider>();
    final isFavorite = favoriteProvider.isFavorite(property.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 380,
                pinned: true,
                backgroundColor: AppColors.background,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: GlassIconButton(
                    icon: FontAwesomeIcons.chevronLeft,
                    iconSize: 15,
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/search');
                      }
                    },
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GlassIconButton(
                      icon: isFavorite ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.heart,
                      iconSize: 17,
                      isActive: isFavorite,
                      onTap: () => favoriteProvider.toggleFavorite(property.id),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        property.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(decoration: const BoxDecoration(gradient: AppColors.softAccentGradient)),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Color(0x99000000)],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        bottom: 24,
                        child: PropertyStatusBadge(label: property.status.label),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppFormatters.money(property.price), style: AppTextStyles.heading.copyWith(fontSize: 32)),
                      const SizedBox(height: 8),
                      Text(property.title, style: AppTextStyles.heading),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(FontAwesomeIcons.locationDot, size: 15, color: AppColors.textSecondary),
                          const SizedBox(width: 8),
                          Expanded(child: Text(property.location, style: AppTextStyles.body.copyWith(color: AppColors.textSecondary))),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          Expanded(child: _DetailMetric(icon: FontAwesomeIcons.bed, value: '${property.beds}', label: 'Beds')),
                          const SizedBox(width: 12),
                          Expanded(child: _DetailMetric(icon: FontAwesomeIcons.bath, value: '${property.baths}', label: 'Baths')),
                          const SizedBox(width: 12),
                          Expanded(child: _DetailMetric(icon: FontAwesomeIcons.rulerCombined, value: '${property.sqft}', label: 'Sqft')),
                        ],
                      ),
                      const SizedBox(height: 26),
                      Text('Overview', style: AppTextStyles.subheading),
                      const SizedBox(height: 8),
                      Text(
                        'A bright, modern property with generous spaces, premium finishing, and a calm residential location. This screen is ready to connect with a backend API later.',
                        style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 24,
            child: SafeArea(
              top: false,
              child: PrimaryButton(label: 'Contact Agent', onPressed: () {}),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailMetric extends StatelessWidget {
  const _DetailMetric({required this.icon, required this.value, required this.label});

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 16, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: AppColors.textPrimary),
          const SizedBox(height: 8),
          Text(value, style: AppTextStyles.subheading),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
