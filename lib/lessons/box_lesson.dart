import 'package:flutter/material.dart';

class BoxDemo extends StatelessWidget {
  const BoxDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Étape 1 : une boîte à décorer
        Container(
          padding: EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text('Container'),
        ),

        // Étape 2 : un espace
        SizedBox(height: 24),

        // Étape 3 : une boîte déjà décorée
        Card(
          elevation: 6,
          child: Padding(padding: EdgeInsets.all(32), child: Text('Card')),
        ),
      ],
    );
  }
}
