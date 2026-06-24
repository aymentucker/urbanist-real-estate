import 'package:go_router/go_router.dart';

import '../features/main/screens/main_tabs_screen.dart';
import '../features/property/screens/property_details_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/discover',
  routes: [
    GoRoute(
      path: '/',
      redirect: (_, __) => '/discover',
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const MainTabsScreen(initialIndex: 0),
    ),
    GoRoute(
      path: '/saved',
      builder: (context, state) => const MainTabsScreen(initialIndex: 1),
    ),
    GoRoute(
      path: '/discover',
      builder: (context, state) => const MainTabsScreen(initialIndex: 2),
    ),
    GoRoute(
      path: '/map',
      builder: (context, state) => const MainTabsScreen(initialIndex: 3),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const MainTabsScreen(initialIndex: 4),
    ),
    GoRoute(
      path: '/property/:id',
      builder: (context, state) => PropertyDetailsScreen(
        propertyId: state.pathParameters['id']!,
      ),
    ),
  ],
);
