import 'package:flutter/material.dart';

class ShoppingList extends StatefulWidget {
  const ShoppingList({super.key});

  @override
  State<ShoppingList> createState() => _ShoppingListState();
}

class _ShoppingListState extends State<ShoppingList> {
  // Étape 1 : les données
  final items = ['Pain', 'Lait', 'Café'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Étape 2 : le titre
        Text('Ma liste', style: TextStyle(fontSize: 32)),

        // Votre code ici
      ],
    );
  }
}
