import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 58,
        height: 5,
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}
