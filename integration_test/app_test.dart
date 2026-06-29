import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
// On importe l'application principale
import 'package:activite5_liste_etudiants/main.dart' as app;

void main() {
  // 1. Initialiser le driver des tests d'intégration
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Tests d\'Intégration de bout en bout (E2E)', () {
    testWidgets(
      'Scénario complet : Lancement, calcul de moyenne et fermeture du dialogue',
      (WidgetTester tester) async {
        // 2. Lancer l'application complète
        app.main();
        // Attendre que l'interface se stabilise
        await tester.pumpAndSettle();

        // 3. Vérifier que nous sommes bien sur la page d'accueil
        expect(find.text('Liste des étudiants'), findsOneWidget);

        // 4. Trouver le bouton de calcul et simuler le clic
        final Finder boutonCalcul = find.text(
          'Calculer la moyenne de la classe',
        );
        expect(boutonCalcul, findsOneWidget);
        await tester.tap(boutonCalcul);

        // 5. Attendre la transition de l'affichage (l'apparition du dialogue)
        await tester.pumpAndSettle();

        // 6. Vérifier que le dialogue d'alerte s'est affiché avec la bonne valeur
        expect(find.byType(AlertDialog), findsOneWidget);
        expect(
          find.text('La moyenne des étudiants est: 14.35'),
          findsOneWidget,
        );

        // 7. Trouver le bouton 'OK' de la boîte de dialogue et cliquer dessus pour la fermer
        final Finder boutonOk = find.text('OK');
        await tester.tap(boutonOk);

        // 8. Attendre que le dialogue disparaisse
        await tester.pumpAndSettle();

        // 9. Vérifier que le dialogue a bien disparu et qu'on est revenu sur l'accueil
        expect(find.byType(AlertDialog), findsNothing);
      },
    );
  });
}
