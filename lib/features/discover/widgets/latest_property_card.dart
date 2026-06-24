import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/property_model.dart';
import '../../search/widgets/property_status_badge.dart';

class LatestPropertyCard extends StatelessWidget {
  const LatestPropertyCard({super.key, required this.property});

  final PropertyModel property;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/property/${property.id}'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: AspectRatio(
          aspectRatio: .86,
          child: Stack(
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
                    colors: [Colors.transparent, Color(0xB3000000)],
                  ),
                ),
              ),
              Positioned(
                top: 16,
                left: 16,
                child: PropertyStatusBadge(label: property.status.label, compact: true),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(FontAwesomeIcons.locationDot, size: 14, color: Colors.white),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            property.location,
                            style: AppTextStyles.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppFormatters.money(property.price),
                      style: AppTextStyles.heading.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _InlineInfo(icon: FontAwesomeIcons.bed, label: '${property.beds} Beds'),
                        const SizedBox(width: 14),
                        _InlineInfo(icon: FontAwesomeIcons.bath, label: '${property.baths} Baths'),
                        const SizedBox(width: 14),
                        _InlineInfo(icon: FontAwesomeIcons.rulerCombined, label: '${property.sqft} Sqft'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InlineInfo extends StatelessWidget {
  const _InlineInfo({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.white),
        const SizedBox(width: 6),
        Text(label, style: AppTextStyles.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
      ],
    );
  }
}
