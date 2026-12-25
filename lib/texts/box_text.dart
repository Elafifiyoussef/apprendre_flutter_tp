import '../lesson.dart';
import '../lessons/box_lesson.dart';

const boxLesson = Lesson(
  title: 'Boîtes et espaces',
  summary: 'Container, Card, Padding, SizedBox',
  file: 'box_lesson.dart',
  demo: BoxDemo(),
  explanation:
      'Les boîtes servent à mettre de la couleur, des bords et de '
      'l\'espace autour d\'un widget.',
  steps: [
    LessonStep(
      'Container',
      'Une boîte que l\'on décore soi-même. padding est l\'espace à '
          'l\'intérieur, borderRadius arrondit les coins.',
      r'''
Container(
  padding: EdgeInsets.all(32),
  decoration: BoxDecoration(
    color: Colors.yellow,
    borderRadius: BorderRadius.circular(24),
  ),
  child: Text('Container'),
),''',
    ),

    LessonStep(
      'SizedBox',
      'Une boîte vide, pratique pour séparer deux widgets.',
      r'''
SizedBox(height: 24),''',
    ),

    LessonStep(
      'Card',
      'Une boîte déjà décorée, avec une ombre réglée par elevation. '
          'Elle n\'a pas d\'option padding : on ajoute un widget Padding.',
      r'''
Card(
  elevation: 6,
  child: Padding(
    padding: EdgeInsets.all(32),
    child: Text('Card'),
  ),
),''',
    ),
  ],
  exercises: [
    Exercise('Arrondissez encore plus les coins du Container.', r'''
borderRadius: BorderRadius.circular(60),'''),

    Exercise('Ajoutez un bord noir au Container, dans BoxDecoration.', r'''
border: Border.all(width: 4),'''),

    Exercise('Passez la Card en orange.', r'''
Card(
  color: Colors.orange,'''),
  ],
);
