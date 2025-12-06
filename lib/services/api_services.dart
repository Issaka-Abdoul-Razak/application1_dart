import 'dart:convert';
import 'package:http/http.dart' as http;
class ApiServices {
  //nous allons creer des methodes statiques
  static dynamic getData(String url) async {
    try {
      var apichaine = "https://jsonplaceholder.typicode.com/posts";
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {

       //on doit convertir la valeur en dynamic
       var value = jsonDecode(response.body);//permet de convertir une chaine en dynamic
       return value;
    }else {
      throw("code : ${response.statusCode} raison : ${response.reasonPhrase} ");
    }
  }catch (e,stackTrace) {//le deuxieme parametre permet d'avoir la trace de l'erreur
    print("$e $stackTrace");
  }
 }
}