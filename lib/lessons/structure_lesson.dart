import 'package:flutter/material.dart';

// Étape 1 : la classe
class MyWidget extends StatelessWidget {
  // Étape 2 : le constructeur
  const MyWidget({super.key});

  // Étape 3 : la variable
  final String text = 'Un Text dans un Container';

  // Étape 4 : la méthode build()
  @override
  Widget build(BuildContext context) {
    // Étape 5 : le widget renvoyé
    return Container(
      color: Colors.yellow,
      padding: const EdgeInsets.all(32),
      child: Text(text),
    );
  }
}
