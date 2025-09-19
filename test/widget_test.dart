import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app_tapiceria/main.dart'; // Ajusta según el nombre de tu paquete

void main() {
  testWidgets('SplashScreen shows and navigates to LoginScreen', (WidgetTester tester) async {
    // Construimos la app
    await tester.pumpWidget(const TapiceriaApp());

    // Verificamos que el splash screen se muestre: texto e ícono
    expect(find.text('Tapicería App'), findsOneWidget);
    expect(find.byIcon(Icons.event_seat), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Simulamos el paso de 3 segundos para el Future.delayed
    await tester.pump(const Duration(seconds: 3));

    // Tras 3 segundos, debe navegar a LoginScreen, verificamos que esté el texto 'Inicio de sesión' en la AppBar
    expect(find.text('Inicio de sesión'), findsOneWidget);
  });
}
