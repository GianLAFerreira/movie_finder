import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/movie_detail.dart';
import '../../data/repository/movie_repository.dart';

class DetailPage extends StatefulWidget {
  final String imdbId;
  const DetailPage({super.key, required this.imdbId});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  MovieDetail? detail;
  bool loading = true;
  bool isFavorite = false;

  MovieRepository get repo => context.read<MovieRepository?>() ?? MovieRepository();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => loading = true);
    final d = await repo.detail(widget.imdbId);
    final fav = await repo.isFavorite(widget.imdbId);
    setState(() {
      detail = d;
      isFavorite = fav;
      loading = false;
    });
  }

  Future<void> _toggleFavorite() async {
    if (detail == null) return;
    if (isFavorite) {
      await repo.removeFavorite(detail!.imdbID);
      setState(() => isFavorite = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Removido dos favoritos')));
    } else {
      await repo.saveFavorite(detail!);
      setState(() => isFavorite = true);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Adicionado aos favoritos')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = detail;

    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : d == null || !d.response
          ? const Center(child: Text('Falha ao carregar detalhes'))
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: d.poster,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (_, __) => const SizedBox(
                height: 300, child: ColoredBox(color: Colors.black12),
              ),
              errorWidget: (_, __, ___) => const Icon(Icons.broken_image, size: 64),
            ),
            const SizedBox(height: 12),
            Text(d.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text('${d.year} • IMDb ${d.imdbRating.isEmpty ? '-' : d.imdbRating}'),
            const SizedBox(height: 12),
            Text(d.plot),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _toggleFavorite,
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
              label: Text(isFavorite ? 'Remover dos Favoritos' : 'Favoritar'),
            ),
          ],
        ),
      ),
    );
  }
}