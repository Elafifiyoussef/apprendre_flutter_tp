import 'package:flutter/material.dart';

class ListDemo extends StatelessWidget {
  const ListDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: ListView.builder(
        // Étape 1 : le nombre de lignes
        itemCount: 100,
        // Étape 2 : comment construire une ligne
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.person),
            title: Text('Étudiant $index'),
          );
        },
      ),
    );
  }
}
