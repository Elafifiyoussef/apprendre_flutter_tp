import 'package:flutter/material.dart';

class MyPage extends StatelessWidget {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Étape 1 : le squelette
    return Scaffold(
      backgroundColor: Colors.white,

      // Étape 2 : la barre du haut
      appBar: AppBar(leading: Icon(Icons.menu), title: Text('appBar')),

      // Étape 3 : le contenu
      body: Center(child: Text('body')),

      // Étape 4 : le bouton flottant
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
