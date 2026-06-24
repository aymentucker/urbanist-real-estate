import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'router.dart';

class UrbanistEstateApp extends StatelessWidget {
  const UrbanistEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Urbanist Estate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}
