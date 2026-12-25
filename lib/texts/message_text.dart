import '../lesson.dart';
import '../lessons/message_lesson.dart';

const messageLesson = Lesson(
  title: 'Messages',
  summary: 'SnackBar, AlertDialog',
  file: 'message_lesson.dart',
  demo: MessageDemo(),
  explanation:
      'SnackBar informe puis disparaît. AlertDialog bloque l\'écran '
      'jusqu\'à la réponse.',
  steps: [
    LessonStep(
      'SnackBar',
      'ScaffoldMessenger affiche le message en bas de la page.',
      r'''
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text('Message envoyé')),
);''',
    ),

    LessonStep(
      'AlertDialog',
      'showDialog ouvre la fenêtre, actions contient ses boutons. '
          'Navigator.pop la ferme, comme une page.',
      r'''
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
);''',
    ),

    LessonStep(
      'Les boutons',
      'Chaque bouton appelle une de nos deux fonctions.',
      r'''
FilledButton(
  onPressed: () => showMessage(context),
  child: Text('SnackBar'),
),''',
    ),
  ],
  exercises: [
    Exercise(
      'Ajoutez un texte sous le titre de la fenêtre. L\'option '
          's\'appelle content.',
      r'''
content: Text('Action définitive.'),''',
    ),

    Exercise('Ajoutez un bouton « Supprimer » à la fenêtre.', r'''
FilledButton(
  onPressed: () => Navigator.pop(context),
  child: Text('Supprimer'),
),'''),
  ],
);
