// Test de fumée : vérifie que le widget racine de l'application (RestartWidget)
// affiche bien son contenu et sait redémarrer l'arbre de widgets.
// MyApp n'est pas testé directement car il dépend de Firebase, qui n'est pas
// initialisé dans l'environnement de test.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient_flutter/main.dart';

void main() {
  testWidgets('RestartWidget affiche son enfant et redémarre l\'arbre',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const RestartWidget(
        child: MaterialApp(home: Scaffold(body: Text('Ocoaching'))),
      ),
    );

    expect(find.text('Ocoaching'), findsOneWidget);

    RestartWidget.restartApp(tester.element(find.text('Ocoaching')));
    await tester.pump();

    expect(find.text('Ocoaching'), findsOneWidget);
  });
}
