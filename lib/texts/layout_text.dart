import '../lesson.dart';
import '../lessons/layout_lesson.dart';

const layoutLesson = Lesson(
  title: 'Lignes et colonnes',
  summary: 'Row, Column',
  file: 'layout_lesson.dart',
  demo: LayoutDemo(),
  explanation:
      'Row et Column rangent plusieurs widgets. Ils ont children, une '
      'liste, et non child. Sur Android, c\'est le rôle de '
      'LinearLayout.',
  steps: [
    LessonStep(
      'Row',
      'Range ses enfants de gauche à droite. mainAxisAlignment dit où '
          'les placer sur la ligne.',
      r'''
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    NumberBox(1),
    NumberBox(2),
    NumberBox(3),
  ],
),''',
    ),

    LessonStep('Column', 'Mêmes options, mais de haut en bas.', r'''
Column(
  children: [
    NumberBox(1),
    NumberBox(2),
    NumberBox(3),
  ],
),'''),

    LessonStep(
      'Notre propre widget',
      'Au lieu de recopier le même carré six fois, on en fait un '
          'widget qui reçoit son numéro.',
      r'''
class NumberBox extends StatelessWidget {
  const NumberBox(this.number, {super.key});

  final int number;''',
    ),
  ],
  exercises: [
    Exercise('Dans la Row, écartez les carrés au maximum.', r'''
mainAxisAlignment: MainAxisAlignment.spaceBetween,'''),

    Exercise('Ajoutez un quatrième carré dans la Column.', r'''
NumberBox(4),'''),

    Exercise(
      'Changez la couleur de tous les carrés en une seule '
          'modification.',
      r'''
color: Colors.purple,''',
    ),
  ],
);
