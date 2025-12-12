import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/search_history_provider.dart';

class SearchHistoryPage extends StatefulWidget {
  const SearchHistoryPage({super.key});

  @override
  State<SearchHistoryPage> createState() => _SearchHistoryPageState();
}

class _SearchHistoryPageState extends State<SearchHistoryPage> {
  @override
  void initState() {
    super.initState();
    // garante carregamento
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SearchHistoryProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final history = context.watch<SearchHistoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscas Recentes'),
        actions: [
          IconButton(
            tooltip: 'Limpar histórico',
            onPressed: history.items.isEmpty
                ? null
                : () => _confirmClear(context),
            icon: const Icon(Icons.delete_sweep),
          )
        ],
      ),
      body: history.items.isEmpty
          ? const Center(child: Text('Nenhuma busca recente'))
          : ListView.separated(
        itemCount: history.items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final term = history.items[index];
          return Dismissible(
            key: ValueKey('$term-$index'),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) => history.removeAt(index),
            child: ListTile(
              leading: const Icon(Icons.history),
              title: Text(term),
              onTap: () {
                // Retorna o termo selecionado para a tela anterior
                Navigator.of(context).pop(term);
              },
            ),
          );
        },
      ),
    );
  }

  void _confirmClear(BuildContext context) async {
    final res = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Limpar histórico'),
        content: const Text('Deseja remover todas as buscas recentes?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Limpar')),
        ],
      ),
    );
    if (res == true && mounted) {
      await context.read<SearchHistoryProvider>().clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Histórico limpo')),
      );
    }
  }
}