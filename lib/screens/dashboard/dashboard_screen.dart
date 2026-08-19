import 'package:flutter/material.dart';
import '../stock/stock_screen.dart';
import '../ventes/pos_screen.dart';
import '../clients/clients_screen.dart';
import '../fournisseurs/fournisseurs_screen.dart';
import '../commandes/commande_screen.dart';
import '../rapports/rapport_screen.dart';
class DashboardScreen extends StatelessWidget{const DashboardScreen({super.key});
@override
Widget build(BuildContext context) {
  return    Scaffold(
  drawer: Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(
          child: Text(
            'PHARMA_GEST',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        ListTile(
          leading: const Icon(Icons.dashboard),
          title: const Text('Tableau de bord'),
          onTap: () {
            Navigator.pop(context);
          },
        ),

        ListTile(
          leading: const Icon(Icons.medication),
          title: const Text('Stock'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const StockScreen(),
              ),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.point_of_sale),
          title: const Text('Ventes'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PosScreen(),
              ),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.people),
          title: const Text('Clients'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ClientsScreen(),
              ),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.business),
          title: const Text('Fournisseurs'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FournisseursScreen(),
              ),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.inventory),
          title: const Text('Commandes'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CommandeScreen(),
              ),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.bar_chart),
          title: const Text('Rapports'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const RapportScreen(),
              ),
            );
          },
        ),
      ],
    ),
  ),

  

    appBar: AppBar(
      title:const Text('Pharma-Gest'),centerTitle: true,),
  body:Padding(padding:const EdgeInsets.all(16.0),
  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
  children: [const Text('Tableau de bord',style: TextStyle(fontSize:28,
  fontWeight: FontWeight.bold, 
                ),
              ),
            SizedBox(height: 20),
            Row(
    children: [Expanded(child: _statCard('Medicaments','0',Icons.medication,),),
    const SizedBox(width: 12),Expanded(child: _statCard('Clients','0',Icons.people,
       ),
     ),
    ],
  ),
  const SizedBox(height: 12),
            Row(children: [
              Expanded(child:_statCard('ventes','0',Icons.point_of_sale,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: _statCard('Stock faible','0',Icons.warning,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
   );
  } 
  // CREATION D'UNE CARTE STATISTIQUE
  Widget _statCard(String titre,String valeur, IconData icone) {
    return Card(child: Padding(padding: EdgeInsets.all(16),child: Column(children: [Icon(icone, size: 40),
    const SizedBox(height: 10),Text(titre,textAlign: TextAlign.center,
                  ),
    const SizedBox(height: 5),
    Text(valeur,style: const 
    TextStyle( fontSize: 24,fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
  }
}