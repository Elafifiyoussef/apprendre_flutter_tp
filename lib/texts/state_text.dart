import '../lesson.dart';
import '../lessons/state_lesson.dart';

const stateLesson = Lesson(
  title: 'Stateless ou stateful',
  summary: 'StatelessWidget, StatefulWidget, setState()',
  file: 'state_lesson.dart',
  demo: StateDemo(),
  explanation:
      'Appuyez trois fois de chaque côté. À gauche, l\'écran reste à '
      '0. À droite, il se met à jour. Pourquoi ?',
  steps: [
    LessonStep(
      'Stateless : l\'écran ne bouge pas',
      'count augmente bien en mémoire (regardez la console), mais '
          'personne ne prévient Flutter. L\'IDE souligne int count : c\'est '
          'voulu, un widget stateless ne doit pas avoir de valeur qui '
          'change.',
      r'''
onPressed: () {
  count++;''',
    ),

    LessonStep(
      'Stateful : le widget',
      'Flutter recrée souvent les widgets : ils ne peuvent pas garder '
          'une valeur. Celui-ci crée donc un State, sa mémoire.',
      r'''
class StatefulCounter extends StatefulWidget {
  const StatefulCounter({super.key});

  @override
  State<StatefulCounter> createState() => _StatefulCounterState();
}''',
    ),

    LessonStep(
      'Stateful : le State',
      'Flutter le garde entre deux affichages. Les variables qui '
          'changent et build() sont ici. Le _ veut dire : privé à ce '
          'fichier.',
      r'''
class _StatefulCounterState extends State<StatefulCounter> {
  int count = 0;''',
    ),

    LessonStep(
      'setState()',
      'Change la valeur et demande à Flutter de rappeler build().',
      r'''
setState(() => count++);''',
    ),
  ],
  exercises: [
    Exercise(
      'Dans StatefulCounter, ajoutez un bouton « - 1 » sous le bouton '
          '« + 1 ».',
      r'''
FilledButton(
  onPressed: () {
    setState(() => count--);
  },
  child: Text('- 1'),
),''',
    ),

    Exercise(
      'Dans le bouton « + 1 » de StatefulCounter, enlevez setState() '
          'et gardez count++. Appuyez : que se passe-t-il ?',
      r'''
count++;''',
    ),
  ],
);
