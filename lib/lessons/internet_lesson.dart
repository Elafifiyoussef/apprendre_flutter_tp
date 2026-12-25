import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class InternetDemo extends StatefulWidget {
  const InternetDemo({super.key});

  @override
  State<InternetDemo> createState() => _InternetDemoState();
}

class _InternetDemoState extends State<InternetDemo> {
  String message = 'Rien de chargé';
  List<String> names = [];

  Future<void> loadNames() async {
    try {
      // Étape 1 : demander les données et attendre la réponse
      final url = Uri.parse('https://jsonplaceholder.typicode.com/users');
      final response = await http.get(url);

      // Étape 2 : transformer le texte JSON en liste
      final List users = jsonDecode(response.body);
      names = [for (final user in users) user['name']];
      message = '${names.length} noms reçus';
    } catch (error) {
      // Étape 3 : prévoir l'échec
      message = 'Échec. Vérifiez la connexion.';
    }

    // Étape 4 : mettre l'écran à jour, s'il est encore affiché
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        FilledButton(onPressed: loadNames, child: Text('Charger la liste')),
        Text(message),
        for (final name in names.take(4)) Text(name),
      ],
    );
  }
}
