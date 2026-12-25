import 'package:flutter/material.dart';

class AnimationDemo extends StatefulWidget {
  const AnimationDemo({super.key});

  @override
  State<AnimationDemo> createState() => _AnimationDemoState();
}

class _AnimationDemoState extends State<AnimationDemo> {
  // Étape 1 : la variable
  bool isBig = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 24,
      children: [
        // Étape 2 : la boîte animée
        SizedBox(
          height: 240,
          child: Center(
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              width: isBig ? 200 : 100,
              height: isBig ? 200 : 100,
              color: isBig ? Colors.yellow : Colors.blue,
            ),
          ),
        ),

        // Étape 3 : le bouton
        FilledButton(
          onPressed: () {
            setState(() => isBig = !isBig);
          },
          child: Text('Animer'),
        ),
      ],
    );
  }
}
