import 'package:flutter/material.dart';
import '../ui/exercises/exercise_1_screen.dart';
import '../ui/exercises/exercise_2_screen.dart';
import '../ui/exercises/exercise_3_screen.dart';
import '../ui/exercises/exercise_4_screen.dart';
import '../ui/exercises/exercise_5_screen.dart';
import '../ui/utilities/utility_bmi_screen.dart';
import '../ui/utilities/utility_gallery_screen.dart';
import '../ui/utilities/utility_game_screen.dart';
import '../ui/utilities/utility_notes_screen.dart';

class AppRoutes {
  static const String exercise1 = '/exercise1';
  static const String exercise2 = '/exercise2';
  static const String exercise3 = '/exercise3';
  static const String exercise4 = '/exercise4';
  static const String exercise5 = '/exercise5';

  static const String utilityNotes = '/utilityNotes';
  static const String utilityBmi = '/utilityBmi';
  static const String utilityGallery = '/utilityGallery';
  static const String utilityGame = '/utilityGame';

  // Esta función es la que faltaba: conecta los nombres de las rutas con las pantallas.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case exercise1:
        return MaterialPageRoute(builder: (_) => const Exercise1Screen());
      case exercise2:
        return MaterialPageRoute(builder: (_) => const Exercise2Screen());
      case exercise3:
        return MaterialPageRoute(builder: (_) => const Exercise3Screen());
      case exercise4:
        return MaterialPageRoute(builder: (_) => const Exercise4Screen());
      case exercise5:
        return MaterialPageRoute(builder: (_) => const Exercise5Screen());
      case utilityNotes:
        return MaterialPageRoute(builder: (_) => const UtilityNotesScreen());
      case utilityBmi:
        return MaterialPageRoute(builder: (_) => const UtilityBmiScreen());
      case utilityGallery:
        return MaterialPageRoute(builder: (_) => const UtilityGalleryScreen());
      case utilityGame:
        return MaterialPageRoute(builder: (_) => const UtilityGameScreen());
      default:
        // Ruta por defecto en caso de error.
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Ruta no encontrada: ${settings.name}'),
            ),
          ),
        );
    }
  }
}
