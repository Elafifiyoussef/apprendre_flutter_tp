import 'package:flutter/material.dart';

class ButtonDemo extends StatelessWidget {
  const ButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        // Étape 1 : l'action principale
        FilledButton(onPressed: () => print('Filled'), child: Text('Filled')),

        // Étape 2 : une action secondaire
        OutlinedButton(
          onPressed: () => print('Outlined'),
          child: Text('Outlined'),
        ),

        // Étape 3 : une action discrète
        TextButton(onPressed: () => print('Text'), child: Text('Text')),

        // Étape 4 : juste une icône
        IconButton(
          onPressed: () => print('Icon'),
          icon: Icon(Icons.favorite, size: 40),
        ),
      ],
    );
  }
}
