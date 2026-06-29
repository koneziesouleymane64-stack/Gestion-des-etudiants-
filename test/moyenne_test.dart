import 'package:flutter_test/flutter_test.dart';
// On utilise "as app" pour éviter que Flutter confonde l'application avec le package de test
import 'package:activite5_liste_etudiants/main.dart' as app;

void main() {
  group('Tests Unitaires - Calcul de la Moyenne', () {
    test('Cas simple : calcul avec deux étudiants (10.0 et 14.0)', () {
      final listEtudiants = [
        app.Etudiant(nom: 'Stagiaire A', moyenne: 10.0),
        app.Etudiant(nom: 'Stagiaire B', moyenne: 14.0),
      ];

      // On appelle la fonction via l'alias app
      final resultat = app.calculateMoyenne(listEtudiants);

      expect(resultat, 12.0);
    });

    test(
      'Cas réel de l\'activité : calcul avec les 5 étudiants de l\'énoncé',
      () {
        final listEtudiants = [
          app.Etudiant(nom: 'Alice', moyenne: 17.25),
          app.Etudiant(nom: 'Bob', moyenne: 16.5),
          app.Etudiant(nom: 'Charlie', moyenne: 11.75),
          app.Etudiant(nom: 'David', moyenne: 12.75),
          app.Etudiant(nom: 'Eve', moyenne: 13.5),
        ];

        final resultat = app.calculateMoyenne(listEtudiants);

        expect(resultat, 14.35);
      },
    );

    test('Cas limite : liste d\'étudiants vide', () {
      final listEtudiants = <app.Etudiant>[];

      final resultat = app.calculateMoyenne(listEtudiants);

      expect(resultat, 0.0);
    });
  });
}
