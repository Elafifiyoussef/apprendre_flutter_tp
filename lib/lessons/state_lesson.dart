import 'package:flutter/material.dart';

class StateDemo extends StatelessWidget {
  const StateDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: StatelessCounter()),
        Expanded(child: StatefulCounter()),
      ],
    );
  }
}

// Étape 1 : count change en mémoire, mais l'écran reste à 0
class StatelessCounter extends StatelessWidget {
  StatelessCounter({super.key});

  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Stateless', style: TextStyle(fontSize: 28)),
        Text('$count', style: TextStyle(fontSize: 120)),
        FilledButton(
          onPressed: () {
            count++;
            print('Stateless, en mémoire : $count');
          },
          child: Text('+ 1'),
        ),
      ],
    );
  }
}

// Étape 2 : le widget, qui crée son State
class StatefulCounter extends StatefulWidget {
  const StatefulCounter({super.key});

  @override
  State<StatefulCounter> createState() => _StatefulCounterState();
}

// Étape 3 : le State, qui garde la valeur
class _StatefulCounterState extends State<StatefulCounter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Stateful', style: TextStyle(fontSize: 28)),
        Text('$count', style: TextStyle(fontSize: 120)),
        FilledButton(
          onPressed: () {
            // Étape 4 : prévenir Flutter
            setState(() => count++);
            print('Stateful, en mémoire : $count');
          },
          child: Text('+ 1'),
        ),
      ],
    );
  }
}
