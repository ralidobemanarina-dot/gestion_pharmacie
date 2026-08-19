
class Medicament {
  final int medicamentId;
  String nom;
  String categorie;
  DateTime dateExpiration;
  int quantite;
  int prix;
  //constructeur 
  Medicament({
    required this.medicamentId,
    required this.nom,
    required this.prix,
    required this.categorie,
    required this.quantite,
    required this.dateExpiration,
  });
}