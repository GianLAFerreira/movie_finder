import 'package:go_router/go_router.dart';
import 'ui/search/search_page.dart';
import 'ui/search/detail_page.dart';
import 'ui/search/favorites_page.dart';
import 'ui/settings/settings_page.dart';
import 'ui/history/search_history_page.dart';


final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'search',
      builder: (context, state) => const SearchPage(),
    ),
    GoRoute(
      path: '/detail/:imdbId',
      name: 'detail',
      builder: (context, state) => DetailPage(imdbId: state.pathParameters['imdbId']!),
    ),
    GoRoute(
      path: '/favorites',
      name: 'favorites',
      builder: (context, state) => const FavoritesPage(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsPage(),
    ),
    GoRoute(
      path: '/history',
      name: 'history',
      builder: (context, state) => const SearchHistoryPage(),
    ),
  ],
);