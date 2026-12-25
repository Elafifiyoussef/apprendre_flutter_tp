import 'package:flutter/material.dart';

class TextDemo extends StatelessWidget {
  const TextDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Étape 1 : un texte simple
        Text('Bonjour'),

        // Étape 2 : un texte avec un style
        Text(
          'Bonjour Flutter',
          style: TextStyle(fontSize: 44, color: Colors.blue),
        ),

        // Étape 3 : une icône
        Icon(Icons.flutter_dash, size: 120, color: Colors.blue),
      ],
    );
  }
}
