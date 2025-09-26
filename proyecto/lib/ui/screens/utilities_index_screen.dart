import 'package:flutter/material.dart';
import '../../core/app_routes.dart';
import '../widgets/clay_card.dart';

class UtilitiesIndexScreen extends StatelessWidget {
  const UtilitiesIndexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Kit de Utilidades'),
        backgroundColor: theme.colorScheme.surface,
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildUtilityTile(context, 'Notas', Icons.note_add_outlined, theme.colorScheme.primary, AppRoutes.utilityNotes),
          _buildUtilityTile(context, 'Calculadora IMC', Icons.monitor_weight_outlined, theme.colorScheme.secondary, AppRoutes.utilityBmi),
          _buildUtilityTile(context, 'Galería Local', Icons.photo_library_outlined, theme.colorScheme.tertiary, AppRoutes.utilityGallery),
          _buildUtilityTile(context, 'Juego', Icons.casino_outlined, theme.colorScheme.primary, AppRoutes.utilityGame),
        ],
      ),
    );
  }

  Widget _buildUtilityTile(BuildContext context, String title, IconData icon, Color color, String route) {
    return ClayCard(
      color: color,
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Theme.of(context).colorScheme.onPrimary),
            const SizedBox(height: 12),
            Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Theme.of(context).colorScheme.onPrimary)),
          ],
        ),
      ),
    );
  }
}
