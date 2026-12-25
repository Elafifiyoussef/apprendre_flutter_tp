import 'package:flutter/material.dart';

import 'lesson.dart';
import 'theme.dart';

// La même page pour toutes les leçons : elle reçoit la leçon à afficher.
class LessonPage extends StatelessWidget {
  const LessonPage({super.key, required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final demo = Padding(
      padding: const EdgeInsets.all(24),
      child: Center(child: lesson.demo),
    );
    final notes = Material(
      color: Colors.white,
      child: LessonNotes(lesson: lesson),
    );

    return Scaffold(
      appBar: AppBar(title: Text(lesson.title)),
      // Grand écran : côte à côte. Téléphone : l'un sous l'autre.
      body: isWide(context)
          ? Row(
              children: [
                Expanded(
                  child: Center(child: SingleChildScrollView(child: demo)),
                ),
                Expanded(child: SingleChildScrollView(child: notes)),
              ],
            )
          : SingleChildScrollView(child: Column(children: [demo, notes])),
    );
  }
}

// L'explication, les étapes et les exercices.
class LessonNotes extends StatelessWidget {
  const LessonNotes({super.key, required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // De la place en bas pour lire la dernière solution.
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 160),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text(lesson.explanation, style: const TextStyle(fontSize: 22)),
          Text('Ouvrez le fichier lib/lessons/${lesson.file}'),

          Text('Étape par étape', style: titleStyle(32, color: blue)),
          for (final (index, step) in lesson.steps.indexed) ...[
            Text('${index + 1}. ${step.title}', style: titleStyle(24)),
            Text(step.text),
            CodeBox(step.code),
          ],

          Text('À vous de jouer', style: titleStyle(32, color: blue)),
          const Text(
            'Modifiez le fichier, enregistrez, regardez le résultat. '
            'Si rien ne change, faites un hot restart (R).',
          ),
          for (final (index, exercise) in lesson.exercises.indexed)
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text(
                '${index + 1}. ${exercise.question}',
                style: const TextStyle(fontSize: 18),
              ),
              subtitle: const Text(
                'Voir la solution',
                style: TextStyle(fontSize: 16, color: blue),
              ),
              children: [CodeBox(exercise.solution)],
            ),
        ],
      ),
    );
  }
}

// Un extrait de code sur fond foncé.
class CodeBox extends StatelessWidget {
  const CodeBox(this.code, {super.key});

  final String code;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: night,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(16),
        child: Text(code, style: codeStyle),
      ),
    );
  }
}
