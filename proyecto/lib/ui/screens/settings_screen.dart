import 'package:flutter/material.dart';
import '../../main.dart';
import '../widgets/clay_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Corregimos el nombre de la clase aquí:
    final appState = ClayPortfolioApp.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes e Información')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClayCard(
            child: SwitchListTile(
              title: const Text('Activar Tema Oscuro'),
              value: appState.isDarkMode,
              onChanged: (_) => appState.toggleTheme(),
              secondary: const Icon(Icons.brightness_6_outlined),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'Creative Portfolio',
              applicationVersion: '4.0.0',
              children: [
                const Text(
                    'Un portafolio con diseño Claymorphism y navegación lateral.')
              ],
            ),
            child: const ClayCard(
              child: ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Acerca de: Hecho por Alexander Ramírez'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
