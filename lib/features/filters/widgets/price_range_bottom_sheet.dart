import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../providers/property_provider.dart';
import '../../shared/widgets/app_bottom_sheet_container.dart';
import '../../shared/widgets/app_switch.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/sheet_close_button.dart';
import '../../shared/widgets/sheet_handle.dart';

class PriceRangeBottomSheet extends StatefulWidget {
  const PriceRangeBottomSheet({super.key});

  @override
  State<PriceRangeBottomSheet> createState() => _PriceRangeBottomSheetState();
}

class _PriceRangeBottomSheetState extends State<PriceRangeBottomSheet> {
  late RangeValues values;
  bool builderPromotions = true;

  @override
  void initState() {
    super.initState();
    final filter = context.read<PropertyProvider>().filter;
    values = RangeValues(filter.minPrice, filter.maxPrice);
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheetContainer(
      heightFactor: .48,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SheetHandle(),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: Text('Price Range (AED)', style: AppTextStyles.heading.copyWith(fontSize: 23))),
              const SheetCloseButton(),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 76,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Positioned.fill(child: CustomPaint(painter: _HistogramPainter())),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 22,
                  child: RangeSlider(
                    min: 0,
                    max: 90000,
                    divisions: 90,
                    values: values,
                    activeColor: AppColors.black,
                    inactiveColor: AppColors.stroke,
                    onChanged: (next) => setState(() => values = next),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _PriceBox(label: 'Minimum', value: values.start)),
              const SizedBox(width: 16),
              Expanded(child: _PriceBox(label: 'Maximum', value: values.end)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Text('Builder promotions', style: AppTextStyles.caption.copyWith(fontSize: 15)),
              const SizedBox(width: 6),
              const Icon(Icons.info_outline, size: 16, color: AppColors.textSecondary),
              const Spacer(),
              AppSwitch(value: builderPromotions, onChanged: (value) => setState(() => builderPromotions = value)),
            ],
          ),
          const Spacer(),
          PrimaryButton(
            label: 'See 4,671 homes',
            onPressed: () {
              context.read<PropertyProvider>().updatePriceRange(values.start, values.end);
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}

class _PriceBox extends StatelessWidget {
  const _PriceBox({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.caption),
          const SizedBox(height: 6),
          Text(AppFormatters.money(value, currency: 'AED '), style: AppTextStyles.subheading.copyWith(fontSize: 20)),
        ],
      ),
    );
  }
}

class _HistogramPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final heights = [22, 38, 55, 44, 68, 49, 36, 58, 42, 34, 50, 40, 72, 38, 46, 61, 53, 64, 37, 30, 47, 26];
    final gap = size.width / (heights.length + 1);
    for (var i = 0; i < heights.length; i++) {
      final x = gap * (i + 1);
      final y1 = size.height - 16;
      final y2 = y1 - heights[i].toDouble() * .72;
      canvas.drawLine(Offset(x, y1), Offset(x, y2), paint);
    }
    final linePaint = Paint()
      ..color = AppColors.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0, size.height - 18), Offset(size.width, size.height - 18), linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
