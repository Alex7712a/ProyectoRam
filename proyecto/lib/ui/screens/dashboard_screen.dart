import 'package:flutter/material.dart';
import '../widgets/clay_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Panel Principal'),
        backgroundColor: theme.colorScheme.surface,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Bienvenido al Portafolio Creativo',
                style: textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Un demo con diseño Claymorphism, colores Bauhaus y navegación lateral.',
                style: textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              ClayCard(
                color: theme.colorScheme.primary,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(Icons.lightbulb_outline, size: 40, color: theme.colorScheme.onPrimary),
                      const SizedBox(height: 12),
                      Text('Navegación', style: textTheme.titleLarge?.copyWith(color: theme.colorScheme.onPrimary)),
                      const SizedBox(height: 8),
                      Text('Usa el panel izquierdo para moverte entre las secciones principales.', textAlign: TextAlign.center, style: textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onPrimary)),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
