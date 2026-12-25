import 'package:flutter/widgets.dart';

// Ce que contient une leçon.
class Lesson {
  const Lesson({
    required this.title,
    required this.summary,
    required this.file,
    required this.demo,
    required this.explanation,
    required this.steps,
    required this.exercises,
  });

  final String title;
  final String summary;
  final String file; // le fichier à ouvrir dans lib/lessons/
  final Widget demo; // le widget à essayer
  final String explanation;
  final List<LessonStep> steps;
  final List<Exercise> exercises;
}

// Une étape : une partie du code, expliquée.
class LessonStep {
  const LessonStep(this.title, this.text, this.code);

  final String title;
  final String text;
  final String code;
}

// Un exercice et sa solution.
class Exercise {
  const Exercise(this.question, this.solution);

  final String question;
  final String solution;
}
