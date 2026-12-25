import '../lesson.dart';
import '../lessons/project_lesson.dart';

const projectLesson = Lesson(
  title: 'Projet : ma liste',
  summary: 'Tout réunir, étape par étape',
  file: 'project_lesson.dart',
  demo: ShoppingList(),
  explanation:
      'À vous de construire une petite app utile. Le point de départ '
      'est presque vide : faites les exercices dans l\'ordre, chacun '
      'ajoute une fonction. La solution complète est dans '
      'solutions/shopping_list.dart.',
  steps: [
    LessonStep(
      'Les données',
      'Une liste de textes, dans le State parce qu\'elle va changer.',
      r'''
final items = ['Pain', 'Lait', 'Café'];''',
    ),

    LessonStep(
      'Le point de départ',
      'Une Column avec un titre. Votre code vient juste après.',
      r'''
Text('Ma liste', style: TextStyle(fontSize: 32)),''',
    ),
  ],
  exercises: [
    Exercise(
      'Affichez chaque article. On peut écrire for dans une liste de '
          'widgets.',
      r'''
for (final item in items)
  ListTile(title: Text(item)),''',
    ),

    Exercise(
      'Au-dessus des articles, ajoutez un champ de saisie. '
          'onSubmitted reçoit le texte quand on appuie sur Entrée.',
      r'''
TextField(
  onSubmitted: (text) {
    setState(() => items.add(text));
  },
  decoration: InputDecoration(labelText: 'Ajouter un article'),
),''',
    ),

    Exercise('Supprimez un article quand on appuie dessus.', r'''
ListTile(
  title: Text(item),
  onTap: () {
    setState(() => items.remove(item));
  },
),'''),

    Exercise(
      'Affichez « La liste est vide » quand il n\'y a plus d\'article.',
      r'''
if (items.isEmpty) Text('La liste est vide'),''',
    ),

    Exercise(
      'Videz le champ après chaque ajout. Un TextEditingController '
          'permet de modifier le texte du champ. Faites ensuite un hot '
          'restart.',
      r'''
final controller = TextEditingController();

TextField(
  controller: controller,
  onSubmitted: (text) {
    setState(() => items.add(text));
    controller.clear();
  },''',
    ),

    Exercise(
      'Si on appuie sur Entrée avec un champ vide, un article vide '
          'est ajouté. Empêchez-le : return arrête la fonction.',
      r'''
onSubmitted: (text) {
  if (text.isEmpty) return;''',
    ),
  ],
);
