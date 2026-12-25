import '../lesson.dart';
import '../lessons/internet_lesson.dart';

const internetLesson = Lesson(
  title: 'Internet',
  summary: 'http, JSON, async et await',
  file: 'internet_lesson.dart',
  demo: InternetDemo(),
  explanation:
      'L\'app demande une liste de noms à un serveur. La réponse prend '
      'du temps : il faut l\'attendre sans bloquer l\'écran.',
  steps: [
    LessonStep(
      'Demander',
      'http.get vient du paquet http, déclaré dans pubspec.yaml. '
          'await attend la réponse. Une fonction qui utilise await est '
          'marquée async.',
      r'''
final url = Uri.parse('https://jsonplaceholder.typicode.com/users');
final response = await http.get(url);''',
    ),

    LessonStep(
      'Lire la réponse',
      'Le serveur envoie du texte au format JSON. jsonDecode le '
          'transforme en liste, et on garde le nom de chaque personne.',
      r'''
final List users = jsonDecode(response.body);
names = [for (final user in users) user['name']];''',
    ),

    LessonStep(
      'Prévoir l\'échec',
      'Sans réseau, le code de try s\'arrête et celui de catch prend '
          'le relais.',
      r'''
} catch (error) {''',
    ),

    LessonStep(
      'Mettre à jour l\'écran',
      'mounted vérifie que la page est encore ouverte : l\'utilisateur '
          'a pu partir pendant l\'attente.',
      r'''
if (mounted) setState(() {});''',
    ),
  ],
  exercises: [
    Exercise('Affichez les adresses e-mail à la place des noms.', r'''
names = [for (final user in users) user['email']];'''),

    Exercise('Affichez 8 lignes au lieu de 4.', r'''
for (final name in names.take(8)) Text(name),'''),

    Exercise(
      'En cas d\'échec, écrivez l\'erreur dans la console, puis testez '
          'sans réseau.',
      r'''
print(error);''',
    ),
  ],
);
