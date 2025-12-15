// Singleton pattern: On veut une seule instance de cette classe dans toute l'application
// Très utile pour les services comme l'accès aux APIs ou aux bases de données
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiServices {
  // Variable privée qui stocke la seule instance de la classe
  static final ApiServices _singleton = ApiServices._internal();

  // Constructeur privé - empêche la création directe d'objets depuis l'extérieur
  ApiServices._internal();

  // Factory constructor - retourne toujours la même instance
  factory ApiServices() => _singleton;

  // Méthode pour récupérer des données depuis une API
  Future<dynamic> getData(String url) async {
    try {
      // On ajoute des headers pour éviter les problèmes avec les APIs
      final Map<String, String> headers = {
        'Content-Type':
            'application/json', // On dit qu'on envoie/reçoit du JSON
        'Accept': 'application/json', // On accepte seulement du JSON en retour
      };

      // On fait la requête HTTP GET vers l'URL fournie
      final response = await http.get(
        Uri.parse(url),
        headers: headers, // On envoie les headers avec la requête
      );

      // Affiche des infos utiles pour le debug
      print('URL appelée: $url');
      print('Code de statut: ${response.statusCode}');
      print('Réponse reçue: ${response.body}');

      if (response.statusCode == 200) {
        // Tout va bien, on convertit le JSON en objet Dart
        return jsonDecode(response.body);
      } else {
        // Erreur HTTP, on lance une exception avec les détails
        throw Exception(
          "Erreur de chargement : code ${response.statusCode}. Raison: ${response.reasonPhrase}",
        );
      }
    } catch (e, stackTrace) {
      // On affiche l'erreur et la pile d'appels pour comprendre ce qui s'est passé
      print("Erreur: $e, --- Pile d'appels: $stackTrace");
      throw e; // On relance l'erreur pour qu'elle soit traitée plus haut
    }
  }
}
