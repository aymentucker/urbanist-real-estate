import 'package:flutter/material.dart';

class NavigationProvider extends ChangeNotifier {
  NavigationProvider() : pageController = PageController(initialPage: 2);

  final PageController pageController;

  int _index = 2;
  int get index => _index;

  static const Duration transitionDuration = Duration(milliseconds: 420);
  static const Curve transitionCurve = Curves.easeOutCubic;

  void setInitialIndex(int value) {
    if (_index != value) {
      _index = value;
      notifyListeners();
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!pageController.hasClients) return;
      final currentPage = pageController.page?.round();
      if (currentPage != value) {
        pageController.jumpToPage(value);
      }
    });
  }

  Future<void> animateToIndex(int value) async {
    if (value == _index) return;

    _index = value;
    notifyListeners();

    if (!pageController.hasClients) return;

    await pageController.animateToPage(
      value,
      duration: transitionDuration,
      curve: transitionCurve,
    );
  }

  void onPageChanged(int value) {
    if (_index == value) return;
    _index = value;
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
