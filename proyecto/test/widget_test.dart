// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

// Se importa el archivo principal de la app.
import 'package:creative_portfolio/main.dart';
// Se importa el Scaffold principal para poder encontrarlo en la prueba.
import 'package:creative_portfolio/ui/scaffolds/main_scaffold.dart';

void main() {
  testWidgets('Initial screen test', (WidgetTester tester) async {
    // Construye la app y dispara un frame.
    await tester.pumpWidget(const ClayPortfolioApp());

    // Verifica que el widget principal (MainScaffold) se renderice correctamente.
    expect(find.byType(MainScaffold), findsOneWidget);
  });
}

