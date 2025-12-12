import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../state/favorites_provider.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FavoritesProvider>().refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: favs.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
        itemCount: favs.items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = favs.items[index];
          return ListTile(
            leading: CachedNetworkImage(
              imageUrl: item.posterUrl,
              width: 50,
              fit: BoxFit.cover,
              placeholder: (_, __) => const SizedBox(
                width: 50, height: 70, child: ColoredBox(color: Colors.black12),
              ),
              errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
            ),
            title: Text(item.title),
            subtitle: Text(item.year),
            onTap: () => context.push('/detail/${item.imdbId}')
                .then((_) => context.read<FavoritesProvider>().refresh()),
          );
        },
      ),
    );
  }
}