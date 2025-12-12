import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_router.dart';
import 'core/app_theme.dart';
import 'data/repository/movie_repository.dart';
import 'state/search_provider.dart';
import 'state/favorites_provider.dart';
import 'state/settings_provider.dart';
import 'state/search_history_provider.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final repo = MovieRepository();
  final settings = SettingsProvider();
  await settings.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => settings),
        ChangeNotifierProvider(create: (_) => SearchProvider(repo)),
        ChangeNotifierProvider(create: (_) => FavoritesProvider(repo)),
        ChangeNotifierProvider(create: (_) => SearchHistoryProvider()..load()),
      ],
      child: const MovieFinderApp(),
    ),
  );
}

class MovieFinderApp extends StatelessWidget {
  const MovieFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return MaterialApp.router(
      title: 'Movie Finder',
      debugShowCheckedModeBanner: false,
      theme: lightTheme(),
      darkTheme: darkTheme(),
      themeMode: settings.darkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: appRouter,
    );
  }
}