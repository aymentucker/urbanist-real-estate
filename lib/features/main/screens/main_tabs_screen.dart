import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/navigation_provider.dart';
import '../../discover/screens/discover_screen.dart';
import '../../map/screens/map_screen.dart';
import '../../saved/screens/saved_homes_screen.dart';
import '../../search/screens/search_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../../shared/widgets/custom_bottom_nav.dart';

class MainTabsScreen extends StatefulWidget {
  const MainTabsScreen({super.key, required this.initialIndex});

  final int initialIndex;

  @override
  State<MainTabsScreen> createState() => _MainTabsScreenState();
}

class _MainTabsScreenState extends State<MainTabsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<NavigationProvider>().setInitialIndex(widget.initialIndex);
    });
  }

  @override
  void didUpdateWidget(covariant MainTabsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialIndex != widget.initialIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        context.read<NavigationProvider>().setInitialIndex(widget.initialIndex);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final navigation = context.watch<NavigationProvider>();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          PageView(
            controller: navigation.pageController,
            onPageChanged: navigation.onPageChanged,
            physics: const BouncingScrollPhysics(),
            allowImplicitScrolling: true,
            children: const [
              SearchScreen(key: PageStorageKey('tab_search')),
              SavedHomesScreen(key: PageStorageKey('tab_saved')),
              DiscoverScreen(key: PageStorageKey('tab_discover')),
              MapScreen(key: PageStorageKey('tab_map')),
              SettingsScreen(key: PageStorageKey('tab_settings')),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 18,
            child: SafeArea(
              top: false,
              child: CustomBottomNav(
                currentIndex: navigation.index,
                onItemSelected: navigation.animateToIndex,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
