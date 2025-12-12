import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../state/search_provider.dart';
import '../../state/settings_provider.dart';
import '../../state/search_history_provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    final settings = context.read<SettingsProvider>();
    if (settings.lastSearch.isNotEmpty) {
      _controller.text = settings.lastSearch;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<SearchProvider>().search(settings.lastSearch);
      });
    }
  }

  void _doSearch() {
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    context.read<SettingsProvider>().saveLastSearch(q);
    context.read<SearchHistoryProvider>().add(q); // salva no histórico
    context.read<SearchProvider>().search(q);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SearchProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie Finder'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Buscas recentes',
            onPressed: () async {
              final term = await context.push<String>('/history');
              if (term != null && term.trim().isNotEmpty && mounted) {
                _controller.text = term;
                _doSearch();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => context.push('/favorites'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Buscar filmes',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onSubmitted: (_) => _doSearch(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: provider.loading ? null : _doSearch,
                  child: const Text('Buscar'),
                ),
              ],
            ),
          ),
          if (provider.loading) const LinearProgressIndicator(),
          if (provider.error != null)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(provider.error!, style: const TextStyle(color: Colors.red)),
            ),
          Expanded(
            child: ListView.separated(
              itemCount: provider.results.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final m = provider.results[index];
                return ListTile(
                  leading: CachedNetworkImage(
                    imageUrl: m.poster,
                    width: 50,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => const SizedBox(
                      width: 50, height: 70, child: ColoredBox(color: Colors.black12),
                    ),
                    errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
                  ),
                  title: Text(m.title),
                  subtitle: Text(m.year),
                  onTap: () => context.push('/detail/${m.imdbID}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}