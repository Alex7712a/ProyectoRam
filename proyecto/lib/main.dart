import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/app_routes.dart'; // Se importa el archivo de rutas
import 'core/app_theme.dart';
import 'ui/scaffolds/main_scaffold.dart';

void main() {
  runApp(const ClayPortfolioApp());
}

class ClayPortfolioApp extends StatefulWidget {
  const ClayPortfolioApp({super.key});

  @override
  State<ClayPortfolioApp> createState() => _ClayPortfolioAppState();

  static _ClayPortfolioAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_ClayPortfolioAppState>()!;
}

class _ClayPortfolioAppState extends State<ClayPortfolioApp> {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final montserratTheme = GoogleFonts.montserratTextTheme(textTheme);

    return MaterialApp(
      title: 'Clay Portfolio',
      theme: AppTheme.lightTheme.copyWith(textTheme: montserratTheme),
      darkTheme: AppTheme.darkTheme.copyWith(textTheme: montserratTheme),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      debugShowCheckedModeBanner: false,
      // Esta línea es la que faltaba y activa el sistema de navegación:
      onGenerateRoute: AppRoutes.onGenerateRoute,
      home: const MainScaffold(),
    );
  }
}




