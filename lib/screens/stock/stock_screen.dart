import 'package:flutter/material.dart';

class StockScreen extends StatefulWidget {
  const StockScreen({super.key});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  final TextEditingController rechercheController =
      TextEditingController();

  // Données temporaires pour commencer
  final List<Map<String, dynamic>> medicaments = [
    {
      'nom': 'Paracétamol',
      'categorie': 'Antalgique',
      'prix': 2500,
      'quantite': 50,
    },
    {
      'nom': 'Amoxicilline',
      'categorie': 'Antibiotique',
      'prix': 5000,
      'quantite': 8,
    },
    {
      'nom': 'Ibuprofène',
      'categorie': 'Antalgique',
      'prix': 3000,
      'quantite': 25,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion du stock'),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Nous créerons le formulaire ensuite.
        },
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            // Recherche
            TextField(
              controller: rechercheController,
              decoration: const InputDecoration(
                labelText: 'Rechercher un médicament',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Liste des médicaments
            Expanded(
              child: ListView.builder(
                itemCount: medicaments.length,

                itemBuilder: (context, index) {
                  final medicament = medicaments[index];

                  return Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.medication),
                      ),

                      title: Text(
                        medicament['nom'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Text(
                        '${medicament['categorie']} • '
                        'Stock : ${medicament['quantite']}',
                      ),

                      trailing: Text(
                        '${medicament['prix']} Ar',
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}