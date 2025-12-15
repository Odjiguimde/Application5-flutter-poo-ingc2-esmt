import 'package:app_api_rest_boutique/componentes/end_drawer_perso.dart';
import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget {
  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {
  // Variable qui stocke la valeur du compteur
  int _compteur = 0;

  @override
  Widget build(BuildContext context) {
    print(
      "Le widget est reconstruit",
    ); // Message de debug pour voir quand le widget se rafraîchit

    return Scaffold(
      // Drawer qui apparaît quand on swipe depuis la droite
      endDrawer: EndDrawerPerso(),

      // Barre d'application en haut de l'écran
      appBar: AppBar(
        // Couleur de fond de l'appbar qui vient du thème
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,

        // Couleur du texte et des icônes de l'appbar qui vient du thème
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,

        // Titre de la page
        title: const Text("Page Compteur"),
      ),

      // Corps de la page
      body: Center(
        child: SafeArea(
          // SafeArea empêche le contenu d'être caché par les encoches du téléphone
          top: true, // Protège le haut
          bottom: true, // Protège le bas

          child: Container(
            margin: const EdgeInsets.all(10), // Marge tout autour
            width: MediaQuery.of(
              context,
            ).size.width, // Prend toute la largeur de l'écran
            // Décoration du container (couleurs, bordures, etc.)
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3,
              ),
              borderRadius: BorderRadius.all(
                Radius.circular(10),
              ), // Coins arrondis
            ),

            // Colonne pour organiser les éléments verticalement
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center, // Centre verticalement
              mainAxisSize: MainAxisSize.max, // Prend tout l'espace disponible

              children: [
                // Texte "valeur :"
                Text(
                  "valeur : ",
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                // La valeur actuelle du compteur
                Text(
                  "$_compteur",
                  style: Theme.of(context).textTheme.titleMedium,
                ),

                // Instructions pour l'utilisateur
                Text(
                  "Cliquez sur le bouton + pour incrémenter le compteur",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),

      // Bouton flottant en bas à droite de l'écran
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Affiche la valeur actuelle dans la console
          print("La valeur du compteur est : $_compteur");

          // setState() dit à Flutter de rafraîchir l'interface
          // Quand _compteur change, le widget se reconstruit
          setState(() {
            _compteur++; // Augmente le compteur de 1
          });
        },
        child: const Icon(Icons.add), // Icône + dans le bouton
      ),
    );
  }
}
