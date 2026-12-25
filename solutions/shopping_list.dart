// La solution complète du projet. Essayez d'abord sans regarder !
import 'package:flutter/material.dart';

class ShoppingList extends StatefulWidget {
  const ShoppingList({super.key});

  @override
  State<ShoppingList> createState() => _ShoppingListState();
}

class _ShoppingListState extends State<ShoppingList> {
  // Étape 1 : les données
  final items = ['Pain', 'Lait', 'Café'];
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Étape 2 : le titre
        Text('Ma liste', style: TextStyle(fontSize: 32)),

        TextField(
          controller: controller,
          onSubmitted: (text) {
            if (text.isEmpty) return;
            setState(() => items.add(text));
            controller.clear();
          },
          decoration: InputDecoration(labelText: 'Ajouter un article'),
        ),
        if (items.isEmpty) Text('La liste est vide'),
        for (final item in items)
          ListTile(
            title: Text(item),
            onTap: () {
              setState(() => items.remove(item));
            },
          ),
      ],
    );
  }
}
