import 'package:flutter/material.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () {
        // Étape 1 : ouvrir la page 2
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SecondPage()),
        );
      },
      child: Text('Ouvrir la page 2'),
    );
  }
}

// Étape 2 : la page 2, une page normale
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Page 2')),
      body: Center(
        child: FilledButton(
          // Étape 3 : revenir
          onPressed: () => Navigator.pop(context),
          child: Text('Revenir'),
        ),
      ),
    );
  }
}
