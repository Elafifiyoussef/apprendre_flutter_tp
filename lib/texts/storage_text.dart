import '../lesson.dart';
import '../lessons/storage_lesson.dart';

const storageLesson = Lesson(
  title: 'Garder des données',
  summary: 'shared_preferences, initState()',
  file: 'storage_lesson.dart',
  demo: StorageDemo(),
  explanation:
      'Appuyez, fermez l\'app, rouvrez-la : le nombre est toujours là. '
      'Testez sur Windows ou sur un téléphone, car Chrome lancé par '
      'Flutter peut tout oublier.',
  steps: [
    LessonStep(
      'Au démarrage',
      'initState() est appelée une seule fois, quand le widget '
          'apparaît. C\'est le bon moment pour relire la valeur.',
      r'''
@override
void initState() {
  super.initState();
  load();
}''',
    ),

    LessonStep(
      'Lire',
      '\'count\' est le nom de la valeur enregistrée. ?? 0 veut dire : '
          '0 s\'il n\'y a encore rien.',
      r'''
final saved = await storage.getInt('count') ?? 0;''',
    ),

    LessonStep(
      'Enregistrer',
      'On met l\'écran à jour, puis on enregistre.',
      r'''
setState(() => count++);
await storage.setInt('count', count);''',
    ),
  ],
  exercises: [
    Exercise(
      'Ajoutez un bouton « Remettre à zéro ». Il faut aussi une '
          'fonction reset().',
      r'''
Future<void> reset() async {
  setState(() => count = 0);
  await storage.setInt('count', count);
}

TextButton(onPressed: reset, child: Text('Remettre à zéro')),''',
    ),
  ],
);
