import 'package:app2/models/enseigant.dart';
import 'package:app2/models/etudiant.dart';
import 'package:app2/services/api_services.dart';

Future<void> main() async {
  //print('Hello, Dart!');
  Etudiant e = Etudiant('Ismael', 'Issaka', 2008, 15.5);
  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);

  print("-"*100);

  //print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  print("-"*100);
  print(e.toString());
//creation d'une map pour representer un etudiant
//string :cles
//dynamic : valeurs,car elles peuvent etre de different type
  Map<String, dynamic> etudiant = {
    'prenom': 'Amina',
    'nom': 'Kone',
    'matricule': 2010,
    'moyenne': 18.0
  };

  //affichage des informations de l'etudiant a partir de la map

  print('affichage des informations de l\'etudiant a partir d\'une map');
  print(etudiant['prenom']);
  print(etudiant['nom']);
  print(etudiant['matricule']);
  print(etudiant['moyenne']);
  print("-"*100);
//creation d'un etudiant a partir de la map
  Etudiant e2= Etudiant(
    etudiant['prenom'],
    etudiant['nom'],
    etudiant['matricule'],
    etudiant['moyenne']
  );
  
  print("|"*100);
  print('la methode From map');
  Etudiant e3= Etudiant.fromMap(etudiant);

  //en programmation on utilise souvent l'instance pour afficher les informations d'un objet
  e3.moyenne=19.5; //utilisation du setter pour modifier la moyenne
  print(e3.toString());
  
//liste des etudiants de type map
  List<Map<String, dynamic>> listeEtudiants = [
    {
      'prenom': 'Amina',
      'nom': 'Kone',
      'matricule': 2010,
      'moyenne': 18.0
    },
    {
      'prenom': 'Moussa',
      'nom': 'Diallo',
      'matricule': 2011,
      'moyenne': 12.5
    },
    {
      'prenom': 'Fatoumata',
      'nom': 'Cisse',
      'matricule': 2012,
      'moyenne': 16.0
    }
  ];
  //parcourir la liste avec foreach
  listeEtudiants.forEach((etudiant) {
    print('prenom: ${etudiant['prenom']}, nom: ${etudiant['nom']}, matricule: ${etudiant['matricule']}, moyenne: ${etudiant['moyenne']}');
  });
  print("-"*100);
  print("utlisation de for in");
  for (var e in listeEtudiants) {
    print(Etudiant.fromMap(e).toString());
 }
 final result = await ApiServices.getData("https://jsonplaceholder.typicode.com/posts");//await comme c'est une fonction asyanchrone
 List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

 print("-"*100);
 for (var e in value) {
   print("${e["name"]}  ${e["username"]}  ${e["email"]}");
 }
 Enseigant en = Enseigant(
  matiere: "Dev_app_Mob", 
  prenom: "Harouna", nom: "Souleymane", 
  matricule: 3001
  );
  print("-"*100);
  //puisqu'on a pas defini de methode toString on va mettre des guillemets pour afficher les informations de l'enseignant
  print("${en.prenom} ${en.nom} ${en.matricule} ${en.matiere}");
}