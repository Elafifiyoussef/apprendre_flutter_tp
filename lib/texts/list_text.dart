import '../lesson.dart';
import '../lessons/list_lesson.dart';

const listLesson = Lesson(
  title: 'Listes',
  summary: 'ListView.builder, ListTile',
  file: 'list_lesson.dart',
  demo: ListDemo(),
  explanation:
      'ListView.builder crée les lignes au fur et à mesure du '
      'défilement, comme RecyclerView sur Android, mais sans Adapter. '
      'L\'accueil de cette app est fait avec.',
  steps: [
    LessonStep(
      'Le nombre de lignes',
      'Sans itemCount, la liste serait infinie.',
      r'''
itemCount: 100,''',
    ),

    LessonStep(
      'Une ligne',
      'Flutter appelle itemBuilder pour chaque ligne visible. index '
          'est son numéro, en partant de 0. ListTile est une ligne toute '
          'prête.',
      r'''
itemBuilder: (context, index) {
  return ListTile(
    leading: Icon(Icons.person),
    title: Text('Étudiant $index'),
  );
},''',
    ),
  ],
  exercises: [
    Exercise('Faites commencer les numéros à 1.', r'''
title: Text('Étudiant ${index + 1}'),'''),

    Exercise(
      'Ajoutez un petit texte sous chaque nom. L\'option s\'appelle '
          'subtitle.',
      r'''
subtitle: Text('Groupe A'),''',
    ),

    Exercise(
      'Quand on appuie sur une ligne, écrivez son numéro dans la '
          'console.',
      r'''
onTap: () => print(index),''',
    ),
  ],
);
