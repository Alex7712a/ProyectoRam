import 'package:flutter/material.dart';
import '../../core/app_routes.dart';
import '../widgets/clay_card.dart';

class ExercisesIndexScreen extends StatelessWidget {
  const ExercisesIndexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Índice de Ejercicios'),
        backgroundColor: theme.colorScheme.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildExerciseTile(context, 'Ejercicio 1: Saludos', 'Contador simple de "Hola Mundo".', AppRoutes.exercise1),
          _buildExerciseTile(context, 'Ejercicio 2: Botones', 'Añadir y limpiar mensajes.', AppRoutes.exercise2),
          _buildExerciseTile(context, 'Ejercicio 3: Formulario', 'Registro de usuario simple.', AppRoutes.exercise3),
          _buildExerciseTile(context, 'Ejercicio 4: Lista', 'Visualización de datos de formulario.', AppRoutes.exercise4),
          _buildExerciseTile(context, 'Ejercicio 5: Juego', 'Piedra, Papel o Tijera.', AppRoutes.exercise5),
        ],
      ),
    );
  }

  Widget _buildExerciseTile(BuildContext context, String title, String subtitle, String route) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ClayCard(
        child: ListTile(
          title: Text(title, style: Theme.of(context).textTheme.titleMedium),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.arrow_forward_ios),
          onTap: () => Navigator.pushNamed(context, route),
        ),
      ),
    );
  }
}
