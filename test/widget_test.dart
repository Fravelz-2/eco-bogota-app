import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eco_bogota/repositories/auth_repository.dart';
import 'package:eco_bogota/screens/auth_screen.dart';

void main() {
  testWidgets('pantalla de autenticación muestra formulario', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: AuthScreen(auth: AuthRepository())),
    );
    await tester.pump();

    expect(find.text('EcoBogotá'), findsOneWidget);
    expect(find.text('Inicia sesión'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}
