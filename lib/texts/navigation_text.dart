import '../lesson.dart';
import '../lessons/navigation_lesson.dart';

const navigationLesson = Lesson(
  title: 'Changer de page',
  summary: 'Navigator.push, Navigator.pop',
  file: 'navigation_lesson.dart',
  demo: FirstPage(),
  explanation:
      'Les pages s\'empilent : push en pose une dessus, pop la retire. '
      'Sur Android, on utiliserait un Intent.',
  steps: [
    LessonStep('Ouvrir une page', 'builder dit quelle page construire.', r'''
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => SecondPage(),
  ),
);'''),

    LessonStep(
      'La page 2',
      'C\'est un widget comme les autres, avec son Scaffold. Flutter '
          'ajoute la flèche retour tout seul.',
      r'''
return Scaffold(
  appBar: AppBar(title: Text('Page 2')),''',
    ),

    LessonStep('Revenir', 'pop retire la page du dessus.', r'''
onPressed: () => Navigator.pop(context),'''),
  ],
  exercises: [
    Exercise('Changez la couleur du fond de la page 2.', r'''
return Scaffold(
  backgroundColor: Colors.amber,'''),

    Exercise(
      'Envoyez un texte à la page 2 et affichez-le comme titre. Il '
          'faut une variable, un constructeur qui la demande, et la '
          'donner à l\'ouverture.',
      r'''
const SecondPage({super.key, required this.title});

final String title;

appBar: AppBar(title: Text(title)),

builder: (context) => SecondPage(title: 'Bonjour'),''',
    ),
  ],
);
