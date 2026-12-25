import 'package:flutter/material.dart';

class MessageDemo extends StatelessWidget {
  const MessageDemo({super.key});

  // Étape 1 : un message court
  void showMessage(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Message envoyé')));
  }

  // Étape 2 : une fenêtre qui attend une réponse
  void showQuestion(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Supprimer ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 24,
      children: [
        // Étape 3 : les boutons qui les ouvrent
        FilledButton(
          onPressed: () => showMessage(context),
          child: Text('SnackBar'),
        ),
        OutlinedButton(
          onPressed: () => showQuestion(context),
          child: Text('AlertDialog'),
        ),
      ],
    );
  }
}
