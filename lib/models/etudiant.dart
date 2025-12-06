class Etudiant {
  //pour dire au compilayteur que les variables doivent etre renseignees avant utilisation
  //late String prenom;
  //late String nom;
  //late int matricule;
  //late double _moyenne;// Attribut privé
 
  //final String prenom;
  //final String nom;
  //final int matricule;
  //double _moyenne;

  String prenom;
  String nom; 
  int matricule;
  double _moyenne;
  //double note;

 // Constructeur avec des arguments positionnels
  Etudiant(this.prenom, this.nom, this.matricule,this._moyenne,);

  //constructeur avec des arguments nommés
//Etudiant({required this.prenom, required this.nom, required this.matricule, required this.note});

  double get moyenne {
    return _moyenne;
  }
 set moyenne(double valeur) {
    if (valeur >= 0 && valeur <= 20) {
      _moyenne = valeur;
    } else {
      print('Moyenne invalide. Elle doit être entre 0 et 20.');
    }
  }
  @override
  String toString() {
    // TODO: implement toString
      return 'prenom: $prenom, nom: $nom, matricule: $matricule, moyenne: $_moyenne';
  }
  //methode pour creer un etudiant a partir d'une map
  static Etudiant fromMap(Map<String, dynamic> et) {
    return Etudiant(
      //autres possibilites de l'ecrire
      et['prenom'],
      et['nom'], 
      et['matricule'],
      et['moyenne'],
      
     /*prenom: et['prenom'],
     nom: et['nom'], 
     matricule: et['matricule'],
     note: et['note'],*/
    );
  }
}