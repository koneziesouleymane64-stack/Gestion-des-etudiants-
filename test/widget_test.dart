import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:activite5_liste_etudiants/main.dart' as app;

void main() {
  group('Tests d\'Interface Graphique', () {
    testWidgets('Vérification des éléments de la Page d\'Accueil', (
      WidgetTester tester,
    ) async {
      // Charger l'application via l'alias
      await tester.pumpWidget(const app.MonApplication());

      // Vérifier la présence des textes clés
      expect(find.text('Liste des étudiants'), findsOneWidget);
      expect(find.text('Calculer la moyenne de la classe'), findsOneWidget);
    });

    testWidgets('Vérification de l\'apparition de la boîte de dialogue', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const app.MonApplication());

      // Clic sur le bouton
      final bouton = find.text('Calculer la moyenne de la classe');
      await tester.tap(bouton);
      await tester.pump(); // Rafraîchir l'affichage

      // Vérifier que l'alerte s'affiche
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Moyenne des étudiants'), findsOneWidget);
    });
  });
}
