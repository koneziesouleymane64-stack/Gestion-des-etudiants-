import 'package:flutter/material.dart';

void main() {
  runApp(MonApplication());
}

// 1. Correction de la classe Etudiant (Variables et constructeur inclus à l'intérieur)
class Etudiant {
  final String nom;
  final double moyenne;
  Etudiant({required this.nom, required this.moyenne});
}

// 2. Correction de la structure de MonApplication et de ses routes
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des étudiants',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: PageAccueil(),
      routes: {'/details': (context) => DetailPage()},
    );
  }
}

class PageAccueil extends StatelessWidget {
  PageAccueil({super.key});

  final List<Etudiant> etudiants = [
    Etudiant(nom: 'Alice', moyenne: 17.25),
    Etudiant(nom: 'Bob', moyenne: 16.5),
    Etudiant(nom: 'Charlie', moyenne: 11.75),
    Etudiant(nom: 'David', moyenne: 12.75),
    Etudiant(nom: 'Eve', moyenne: 13.5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Liste des étudiants'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      // 3. Correction du body : Utilisation d'une Column à l'intérieur du Padding
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Liste des étudiants et de leurs moyennes :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index) {
                  final etudiant = etudiants[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: ListTile(
                      title: Text('Nom: \${etudiant.nom}'),
                      subtitle: Text('Moyenne : \${etudiant.moyenne}'),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/details',
                          arguments: etudiant,
                        );
                      },
                    ),
                  );
                },
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16.0),
              ),
              child: const Text('Calculer la moyenne de la classe'),
              onPressed: () {
                final average = calculateMoyenne(etudiants);
                moyenneAlertDialog(context, average); // Afficher l'alerte
              },
            ),
          ],
        ),
      ),
    );
  }
}

// 4. Correction de la logique algorithmique (Calcul exact en double)
double calculateMoyenne(List<Etudiant> etudiants) {
  if (etudiants.isEmpty) return 0.0;
  double total = 0.0;
  for (var etudiant in etudiants) {
    total += etudiant.moyenne; // Pas de cast "as int", cumul direct
  }
  return total / etudiants.length;
}

void moyenneAlertDialog(BuildContext context, double average) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Moyenne des étudiants'),
        content: Text('La moyenne des étudiants est: \$average'),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },

            child: const Text('OK'),
          ),
        ],
      );
    },
  );
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});
  @override
  Widget build(BuildContext context) {
    // Récupération sécurisée de l'argument de type Etudiant
    final etudiant = ModalRoute.of(context)!.settings.arguments as Etudiant;
    return Scaffold(
      appBar: AppBar(title: const Text('Détails de l\'étudiant')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Nom de l\'étudiant : \${etudiant.nom}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Moyenne : \${etudiant.moyenne}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
