import 'package:flutter/material.dart';

class InputDemo extends StatefulWidget {
  const InputDemo({super.key});

  @override
  State<InputDemo> createState() => _InputDemoState();
}

class _InputDemoState extends State<InputDemo> {
  // Étape 1 : la variable
  String name = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 24,
      children: [
        // Étape 3 : l'affichage
        Text('Bonjour $name', style: TextStyle(fontSize: 32)),

        // Étape 2 : le champ de saisie
        TextField(
          onChanged: (text) {
            setState(() => name = text);
          },
          decoration: InputDecoration(labelText: 'Votre prénom'),
        ),
      ],
    );
  }
}
