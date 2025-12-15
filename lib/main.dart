import 'package:app_api_rest_boutique/pages/page_acceuil.dart';
import 'package:app_api_rest_boutique/utils/app_constants.dart';
import 'package:app_api_rest_boutique/utils/routeur.dart';
import 'package:app_api_rest_boutique/utils/theme_perso.dart';
import 'package:flutter/material.dart';

// Point d'entrée de l'application - C'est ici que tout commence
void main() {
  runApp(MonAppli());
}

// Notre application principale - C'est un widget sans état (StatelessWidget)
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp c'est le widget racine qui configure toute l'application
    return MaterialApp(
      title:
          AppConstants.nomDeApplication, // Nom de l'app qui apparaît dans l'app
      debugShowCheckedModeBanner:
          false, // Enlève le bandeau "DEBUG" en haut à droite
      // themeMode: Définit quel thème utiliser
      themeMode: ThemeMode
          .system, // L'app utilise automatiquement le thème clair ou sombre selon le téléphone

      theme: ThemePerso.modeclair, // Thème à utiliser en mode clair
      darkTheme: ThemePerso.modesombre, // Thème à utiliser en mode sombre

      initialRoute:
          Routeur.routeInitiale, // Première page à afficher quand l'app démarre
      // Si on essaie d'accéder à une route qui n'existe pas, on affiche la page d'accueil
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAcceuil()),

      routes:
          Routeur.routes, // Liste de toutes les pages disponibles dans l'app
    );
  }
}
