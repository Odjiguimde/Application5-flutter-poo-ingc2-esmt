// On utilise des tirets (-) dans les noms des routes pour suivre les bonnes pratiques
import 'package:app_api_rest_boutique/pages/page_acceuil.dart';
import 'package:app_api_rest_boutique/pages/page_compteur.dart';
import 'package:flutter/material.dart';

// Classe abstraite pour gérer les routes de l'application
abstract class Routeur {
  // La première page qui s'affiche quand l'application démarre
  static const String routeInitiale = '/page-compteur';

  // Dictionnaire qui associe chaque nom de route à la page correspondante
  // Clé: nom de la route (ex: '/page-compteur')
  // Valeur: fonction qui crée la page quand on navigue vers cette route
  static Map<String, WidgetBuilder> routes = {
    // Route pour la page compteur
    "/page-compteur": (context) => PageCompteur(),

    // Route pour la page d'accueil
    "/page-accueil": (context) => const PageAcceuil(),

    // Note: On doit ajouter une nouvelle entrée ici pour chaque nouvelle page qu'on crée
  };
}
