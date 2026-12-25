import '../lesson.dart';
import '../lessons/text_lesson.dart';

const textLesson = Lesson(
  title: 'Texte et icônes',
  summary: 'Text, Icon, TextStyle',
  file: 'text_lesson.dart',
  demo: TextDemo(),
  explanation:
      'Text affiche un texte, Icon affiche une icône. Les deux se '
      'règlent avec des options.',
  steps: [
    LessonStep(
      'Un texte simple',
      'Le texte à afficher va entre les parenthèses.',
      r'''
Text('Bonjour'),''',
    ),

    LessonStep(
      'Un texte avec un style',
      'style reçoit un TextStyle : la taille, la couleur, '
          'l\'épaisseur...',
      r'''
Text(
  'Bonjour Flutter',
  style: TextStyle(
    fontSize: 44,
    color: Colors.blue,
  ),
),''',
    ),

    LessonStep(
      'Une icône',
      'Flutter fournit beaucoup d\'icônes : tapez Icons. puis '
          'Ctrl+Espace pour voir la liste.',
      r'''
Icon(
  Icons.flutter_dash,
  size: 120,
  color: Colors.blue,
),''',
    ),
  ],
  exercises: [
    Exercise('Remplacez l\'icône par un cœur rouge.', r'''
Icon(
  Icons.favorite,
  size: 120,
  color: Colors.red,
),'''),

    Exercise(
      'Mettez « Bonjour Flutter » en gras. L\'option de TextStyle '
          's\'appelle fontWeight.',
      r'''
fontWeight: FontWeight.bold,''',
    ),
  ],
);
