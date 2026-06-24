import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.child,
    this.showBottomNav = false,
    this.extendBehindNav = false,
  });

  final Widget child;
  final bool showBottomNav;
  final bool extendBehindNav;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: child,
    );
  }
}
