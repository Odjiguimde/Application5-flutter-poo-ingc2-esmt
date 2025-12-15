// On utilise abstract pour dire qu'on peut pas créer d'objets de cette classe
// C'est juste un conteneur pour nos thèmes, pas besoin de l'instancier
import 'package:flutter/material.dart';

abstract class ThemePerso {
  // ThemeData c'est la classe qui définit tout l'apparence de l'app
  // Ici on crée notre thème pour le mode clair
  static final modeclair = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors
          .white, // Couleur de départ qui va générer automatiquement d'autres couleurs
      primary: const Color.fromARGB(255, 133, 227, 211), // Couleur principale
      secondary: const Color.fromARGB(255, 227, 151, 176), // Couleur secondaire
      tertiary: Colors.amber, // Troisième couleur pour des petits détails
      error: Colors.red, // Couleur pour les erreurs
    ),
    useMaterial3: true, // Active Material Design 3 (plus moderne)
    // Configuration de l'appbar (la barre en haut de l'écran)
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.green, // Couleur de fond de l'appbar
      foregroundColor:
          Colors.white, // Couleur du texte et des icônes dans l'appbar
      centerTitle: true, // Centrer le titre par défaut
    ),

    // Définition des styles de texte pour toute l'application
    textTheme: TextTheme(
      // Les styles title* sont pour les titres dans les composants comme ListTile
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold, // Gras parce que c'est un titre
        color: Colors.black,
      ),
      titleSmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      titleMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),

      // Les styles headline* sont pour les grands titres de page
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),

      // Les styles body* sont pour le texte normal (paragraphes)
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),

      // Les styles label* sont pour les petits textes (boutons, etc.)
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    ),
  );

  // Même chose mais pour le mode sombre
  static final modesombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.black, // Ici on part sur du noir pour le mode sombre
      primary: Colors.pink, // Couleur principale différente pour le mode sombre
      secondary: const Color.fromARGB(
        255,
        227,
        151,
        176,
      ), // Même couleur secondaire
      tertiary: Colors.amber, // Même couleur tertiaire
      error: Colors.red, // Même couleur d'erreur
    ),
    useMaterial3: true, // Toujours Material Design 3
    // Textes en blanc pour le mode sombre
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white, // Blanc au lieu de noir
      ),
      titleSmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      titleMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),

      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),

      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),

      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );
}
