class Commande {
  final int commandeId;
  int medicamentId;
  String statut;
  int quantiteCommande;
  DateTime dateCommande;
  //constructeur 
Commande({
  required this.commandeId,
  required this.quantiteCommande,
  required this.medicamentId,
  required this.dateCommande,
  required this.statut,
  })

}