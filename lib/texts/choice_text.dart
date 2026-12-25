import '../lesson.dart';
import '../lessons/choice_lesson.dart';

const choiceLesson = Lesson(
  title: 'Faire un choix',
  summary: 'Switch, Checkbox, Slider',
  file: 'choice_lesson.dart',
  demo: ChoiceDemo(),
  explanation:
      'Ces trois widgets suivent la même règle : value est la valeur '
      'affichée, onChanged donne la nouvelle.',
  steps: [
    LessonStep('L\'interrupteur', 'value est un bool : vrai ou faux.', r'''
SwitchListTile(
  title: Text('Wi-Fi'),
  value: wifi,
  onChanged: (value) {
    setState(() => wifi = value);
  },
),'''),

    LessonStep(
      'La case à cocher',
      'Pareil, sauf que value pourrait être null. Le ! dit : je suis '
          'sûr qu\'elle ne l\'est pas.',
      r'''
CheckboxListTile(
  title: Text("J'accepte"),
  value: accepted,
  onChanged: (value) {
    setState(() => accepted = value!);
  },
),''',
    ),

    LessonStep(
      'Le curseur',
      'value est un nombre à virgule, entre 0 et max.',
      r'''
Slider(
  value: volume,
  max: 10,
  onChanged: (value) {
    setState(() => volume = value);
  },
),''',
    ),
  ],
  exercises: [
    Exercise('Faites aller le curseur jusqu\'à 100.', r'''
max: 100,'''),

    Exercise(
      'Affichez « Merci ! » seulement si la case est cochée. On peut '
          'écrire if dans une liste de widgets.',
      r'''
if (accepted) Text('Merci !'),''',
    ),
  ],
);
