import '../lesson.dart';
import '../lessons/structure_lesson.dart';

const structureLesson = Lesson(
  title: 'Structure d\'un widget',
  summary: 'class, constructeur, variable, build()',
  file: 'structure_lesson.dart',
  demo: MyWidget(),
  explanation:
      'Dans Flutter, tout ce qui s\'affiche est un widget, et tous les '
      'widgets s\'écrivent de la même façon.',
  steps: [
    LessonStep(
      'La classe',
      'extends dit quel type de widget on crée. StatelessWidget : un '
          'widget qui ne change pas.',
      r'''
class MyWidget extends StatelessWidget {''',
    ),

    LessonStep(
      'Le constructeur',
      'Il sert à créer le widget : MyWidget(). super.key est son '
          'identifiant, gardez-le tel quel.',
      r'''
const MyWidget({super.key});''',
    ),

    LessonStep(
      'La variable',
      'Une donnée du widget. final veut dire qu\'elle ne change plus.',
      r'''
final String text = 'Un Text dans un Container';''',
    ),

    LessonStep(
      'La méthode build()',
      'Flutter l\'appelle pour savoir quoi afficher. @override : on '
          'écrit notre version d\'une méthode qui existe déjà.',
      r'''
@override
Widget build(BuildContext context) {''',
    ),

    LessonStep(
      'Le widget renvoyé',
      'build() renvoie un seul widget, qui peut en contenir d\'autres '
          'avec child.',
      r'''
return Container(
  color: Colors.yellow,
  padding: const EdgeInsets.all(32),
  child: Text(text),
);''',
    ),
  ],
  exercises: [
    Exercise('Changez le texte affiché.', r'''
final String text = 'Bonjour la classe';'''),

    Exercise('Passez la boîte en vert.', r'''
color: Colors.green,'''),

    Exercise('Doublez l\'espace autour du texte.', r'''
padding: const EdgeInsets.all(64),'''),
  ],
);
