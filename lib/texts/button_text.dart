import '../lesson.dart';
import '../lessons/button_lesson.dart';

const buttonLesson = Lesson(
  title: 'Boutons',
  summary: 'FilledButton, OutlinedButton, TextButton, IconButton',
  file: 'button_lesson.dart',
  demo: ButtonDemo(),
  explanation:
      'Tous les boutons marchent pareil : onPressed dit quoi faire, '
      'child dit quoi afficher. Ici, print écrit dans la console.',
  steps: [
    LessonStep('FilledButton', 'Pour l\'action principale de la page.', r'''
FilledButton(
  onPressed: () => print('Filled'),
  child: Text('Filled'),
),'''),

    LessonStep(
      'OutlinedButton',
      'Pour une action secondaire. Seul le nom du widget change.',
      r'''
OutlinedButton(
  onPressed: () => print('Outlined'),
  child: Text('Outlined'),
),''',
    ),

    LessonStep('TextButton', 'Pour une action discrète.', r'''
TextButton(
  onPressed: () => print('Text'),
  child: Text('Text'),
),'''),

    LessonStep('IconButton', 'Juste une icône : icon remplace child.', r'''
IconButton(
  onPressed: () => print('Icon'),
  icon: Icon(Icons.favorite, size: 40),
),'''),
  ],
  exercises: [
    Exercise('Désactivez le premier bouton.', r'''
FilledButton(
  onPressed: null,'''),

    Exercise(
      'Ajoutez un ElevatedButton, avec les mêmes options que les '
          'autres.',
      r'''
ElevatedButton(
  onPressed: () => print('Elevated'),
  child: Text('Elevated'),
),''',
    ),
  ],
);
