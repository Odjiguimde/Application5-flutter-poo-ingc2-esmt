import 'dart:convert';

import 'package:app_api_rest_boutique/utils/services/api_services.dart';
import 'package:flutter/material.dart';

class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {
  // Liste pour stocker les données récupérées depuis l'API
  List<Map<String, dynamic>> data = [];

  // Booléen pour savoir si on est en train de charger les données
  bool _isLoading = false;

  // String pour stocker les messages d'erreur s'il y en a
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    // Dès que la page est créée, on charge les données
    _loadData();
  }

  // Méthode qui charge les données depuis l'API
  Future<void> _loadData() async {
    // On dit à l'interface qu'on commence le chargement
    setState(() {
      _isLoading = true;
      _errorMessage = ''; // On efface les anciennes erreurs
    });

    try {
      // On crée une instance de notre service API
      ApiServices apiServices = ApiServices();

      // On appelle l'API pour récupérer la liste des utilisateurs
      // Cette API de test nous renvoie des faux utilisateurs
      final result = await apiServices.getData(
        "https://jsonplaceholder.typicode.com/users",
      );

      // Debug: on affiche les données reçues dans la console
      print(jsonEncode(result));

      // On met à jour l'interface avec les nouvelles données
      setState(() {
        _isLoading = false;
        // On convertit le résultat en liste de Map
        data = List<Map<String, dynamic>>.from(result);
      });
    } catch (e) {
      // Si quelque chose se passe mal, on gère l'erreur
      print('Erreur lors du chargement: $e');
      setState(() {
        _isLoading = false;
        _errorMessage = 'Erreur: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: const Text("Page Accueil"),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 3,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),

          // Affichage conditionnel selon l'état
          child: _isLoading
              ? Center(child: CircularProgressIndicator()) // En chargement
              : _errorMessage.isNotEmpty
              ? Center(
                  // Une erreur est survenue
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Erreur de connexion",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      SizedBox(height: 10),
                      Text(
                        _errorMessage,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.red),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _loadData, // Bouton pour réessayer
                        child: Text("Réessayer"),
                      ),
                    ],
                  ),
                )
              : (data
                        .isNotEmpty // Données disponibles
                    ? ListView.separated(
                        itemBuilder: (context, index) {
                          // Crée un élément de la liste pour chaque utilisateur
                          return ListTile(
                            leading: CircleAvatar(
                              // Image de profil aléatoire basée sur l'ID
                              backgroundImage: NetworkImage(
                                "https://i.pravatar.cc/150?img=${data[index]["id"]}",
                              ),
                              radius: 60,
                            ),
                            title: Text(
                              data[index]["name"],
                            ), // Nom de l'utilisateur
                            subtitle: Text(
                              data[index]["email"],
                            ), // Email de l'utilisateur
                          );
                        },
                        separatorBuilder: (context, index) {
                          // Ligne de séparation entre les éléments
                          return Divider(
                            color: Theme.of(context).colorScheme.tertiary,
                            thickness: 4,
                          );
                        },
                        itemCount: data.length, // Nombre total d'éléments
                      )
                    : Center(
                        // Aucune donnée disponible
                        child: Text(
                          "Aucune donnée disponible",
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      )),
        ),
      ),
    );
  }
}
