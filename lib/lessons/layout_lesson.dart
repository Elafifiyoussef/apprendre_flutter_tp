import 'package:flutter/material.dart';

class LayoutDemo extends StatelessWidget {
  const LayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Row', style: TextStyle(fontSize: 32)),
        // Étape 1 : de gauche à droite
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [NumberBox(1), NumberBox(2), NumberBox(3)],
        ),

        SizedBox(height: 24),

        Text('Column', style: TextStyle(fontSize: 32)),
        // Étape 2 : de haut en bas
        Column(children: [NumberBox(1), NumberBox(2), NumberBox(3)]),
      ],
    );
  }
}

// Étape 3 : notre propre widget, un carré avec un numéro
class NumberBox extends StatelessWidget {
  const NumberBox(this.number, {super.key});

  final int number;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      margin: EdgeInsets.all(6),
      alignment: Alignment.center,
      color: Colors.blue,
      child: Text(
        '$number',
        style: TextStyle(fontSize: 40, color: Colors.white),
      ),
    );
  }
}
