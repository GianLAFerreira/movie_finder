import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/settings_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final controller = TextEditingController(text: settings.lastSearch);

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Tema escuro'),
            value: settings.darkMode,
            onChanged: (v) => context.read<SettingsProvider>().toggleDarkMode(v),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Última busca padrão',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (v) => context.read<SettingsProvider>().saveLastSearch(v),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => context.read<SettingsProvider>().saveLastSearch(controller.text),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }
}