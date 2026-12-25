import 'package:flutter/material.dart';

import 'lesson_page.dart';
import 'lessons.dart';
import 'theme.dart';

// L'accueil : la liste des leçons.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TP Flutter')),
      body: ListView.builder(
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final lesson = lessons[index];

          return ListTile(
            leading: Text('${index + 1}', style: titleStyle(40, color: blue)),
            title: Text(lesson.title),
            subtitle: Text(lesson.summary),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => openPage(context, LessonPage(lesson: lesson)),
          );
        },
      ),
    );
  }

  // Navigator empile une nouvelle page. La flèche retour la retire.
  void openPage(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }
}
