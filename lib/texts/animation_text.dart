import '../lesson.dart';
import '../lessons/animation_lesson.dart';

const animationLesson = Lesson(
  title: 'Animations',
  summary: 'AnimatedContainer, Duration',
  file: 'animation_lesson.dart',
  demo: AnimationDemo(),
  explanation:
      'AnimatedContainer est un Container qui passe en douceur de ses '
      'anciennes valeurs aux nouvelles.',
  steps: [
    LessonStep('La variable', 'Elle dit dans quel état est la boîte.', r'''
bool isBig = false;'''),

    LessonStep(
      'La boîte animée',
      'condition ? a : b veut dire : a si c\'est vrai, sinon b. '
          'duration est la durée du passage.',
      r'''
AnimatedContainer(
  duration: Duration(milliseconds: 500),
  width: isBig ? 200 : 100,
  height: isBig ? 200 : 100,
  color: isBig ? Colors.yellow : Colors.blue,
),''',
    ),

    LessonStep('Le bouton', 'Il inverse isBig. Flutter fait le reste.', r'''
setState(() => isBig = !isBig);'''),
  ],
  exercises: [
    Exercise('Ralentissez l\'animation : 2 secondes.', r'''
duration: Duration(seconds: 2),'''),

    Exercise('Faites rebondir la boîte. L\'option s\'appelle curve.', r'''
curve: Curves.bounceOut,'''),
  ],
);
