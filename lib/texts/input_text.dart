import '../lesson.dart';
import '../lessons/input_lesson.dart';

const inputLesson = Lesson(
  title: 'Saisir du texte',
  summary: 'TextField, onChanged',
  file: 'input_lesson.dart',
  demo: InputDemo(),
  explanation:
      'TextField est le champ de saisie, comme EditText sur Android. '
      'Tapez votre prénom.',
  steps: [
    LessonStep(
      'La variable',
      'Le texte tapé change : il va dans le State, donc le widget est '
          'stateful.',
      r'''
String name = '';''',
    ),

    LessonStep(
      'Le champ de saisie',
      'onChanged reçoit le texte à chaque lettre tapée. On le range '
          'dans name avec setState().',
      r'''
TextField(
  onChanged: (text) {
    setState(() => name = text);
  },
  decoration: InputDecoration(labelText: 'Votre prénom'),
),''',
    ),

    LessonStep(
      'L\'affichage',
      '\$name met la valeur de la variable dans le texte.',
      r'''
Text('Bonjour $name', style: TextStyle(fontSize: 32)),''',
    ),
  ],
  exercises: [
    Exercise('Cachez les lettres, comme pour un mot de passe.', r'''
TextField(
  obscureText: true,'''),

    Exercise(
      'Affichez le nombre de lettres tapées. La longueur d\'un texte '
          'est name.length.',
      r'''
Text('${name.length} lettres'),''',
    ),
  ],
);
