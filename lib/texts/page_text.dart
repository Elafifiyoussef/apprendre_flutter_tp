import 'package:flutter/material.dart';

import '../lesson.dart';
import '../lessons/page_lesson.dart';

const pageLesson = Lesson(
  title: 'Structure d\'une page',
  summary: 'Scaffold, AppBar, FloatingActionButton',
  file: 'page_lesson.dart',
  demo: Card(
    elevation: 6,
    clipBehavior: Clip.antiAlias,
    child: SizedBox(width: 300, height: 400, child: MyPage()),
  ),
  explanation:
      'Scaffold est le squelette d\'une page. Il donne une place à '
      'chaque partie, on remplit celles dont on a besoin.',
  steps: [
    LessonStep(
      'Le squelette',
      'On renvoie un Scaffold depuis build(). backgroundColor est la '
          'couleur du fond.',
      r'''
return Scaffold(
  backgroundColor: Colors.white,''',
    ),

    LessonStep(
      'La barre du haut',
      'leading est à gauche, title est le titre.',
      r'''
appBar: AppBar(
  leading: Icon(Icons.menu),
  title: Text('appBar'),
),''',
    ),

    LessonStep(
      'Le contenu',
      'body est la grande zone du milieu. Center place son enfant au '
          'centre.',
      r'''
body: Center(
  child: Text('body'),
),''',
    ),

    LessonStep(
      'Le bouton flottant',
      'Pour l\'action principale de la page. onPressed dit quoi faire '
          'quand on appuie.',
      r'''
floatingActionButton: FloatingActionButton(
  onPressed: () {},
  child: Icon(Icons.add),
),''',
    ),
  ],
  exercises: [
    Exercise('Changez la couleur du fond de la page.', r'''
backgroundColor: Colors.amber,'''),

    Exercise(
      'Dans l\'AppBar, ajoutez une icône de recherche à droite. '
          'L\'option s\'appelle actions et attend une liste.',
      r'''
actions: [Icon(Icons.search)],''',
    ),

    Exercise(
      'Dans le Scaffold, ajoutez une barre en bas avec '
          'bottomNavigationBar.',
      r'''
bottomNavigationBar: BottomAppBar(
  child: Text('En bas'),
),''',
    ),
  ],
);
