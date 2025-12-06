import 'package:app2/models/personne.dart';

class Enseigant extends Personne{
  final String matiere;
  Enseigant({
    required super.prenom, 
    required super.nom, 
    required super.matricule,
    required this.matiere
    });
  @override
  String getNom() {
    // TODO: implement getNom
    return this.getNom();
  }

  @override
  String getPrenom() {
    // TODO: implement getPrenom
    return this.getPrenom();
  }

}