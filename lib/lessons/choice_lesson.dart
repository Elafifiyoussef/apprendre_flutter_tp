import 'package:flutter/material.dart';

class ChoiceDemo extends StatefulWidget {
  const ChoiceDemo({super.key});

  @override
  State<ChoiceDemo> createState() => _ChoiceDemoState();
}

class _ChoiceDemoState extends State<ChoiceDemo> {
  bool wifi = true;
  bool accepted = false;
  double volume = 5;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Étape 1 : l'interrupteur
        SwitchListTile(
          title: Text('Wi-Fi'),
          value: wifi,
          onChanged: (value) {
            setState(() => wifi = value);
          },
        ),

        // Étape 2 : la case à cocher
        CheckboxListTile(
          title: Text("J'accepte"),
          value: accepted,
          onChanged: (value) {
            setState(() => accepted = value!);
          },
        ),

        // Étape 3 : le curseur
        Slider(
          value: volume,
          max: 10,
          onChanged: (value) {
            setState(() => volume = value);
          },
        ),
        Text('Volume : ${volume.round()}'),
      ],
    );
  }
}
