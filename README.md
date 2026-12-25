# TP Flutter

Ce TP vous apprend les bases de Flutter par la pratique : 15 leçons courtes, puis un petit
projet. Chaque leçon montre un widget à essayer, explique son code étape par étape et
propose des exercices avec leur solution.

## Avant de commencer

1. Installez Flutter : <https://docs.flutter.dev/get-started>
2. Dans un terminal, vérifiez l'installation avec `flutter doctor`. La commande dit ce qui
   manque.
3. Ouvrez un terminal dans le dossier de ce projet, puis :

```
flutter pub get
flutter run
```

`flutter pub get` télécharge les paquets utilisés par l'app. `flutter run` lance l'app. Si
plusieurs appareils sont disponibles, Flutter vous demande lequel utiliser. Pour choisir
directement Chrome ou Windows :

```
flutter run -d chrome
flutter run -d windows
```

**Sur Windows :** si Flutter affiche « Building with plugins requires symlink support »,
activez le mode développeur : tapez `start ms-settings:developers` dans un terminal.

**Avec Android Studio :** ouvrez le dossier, choisissez un appareil en haut, puis **Run**.

## Comment faire le TP

Gardez l'app ouverte à côté de votre éditeur. Pour chaque leçon :

1. Ouvrez la leçon dans l'app et essayez le widget.
2. Lisez l'explication et la partie « Étape par étape ».
3. Ouvrez le fichier de la leçon dans `lib/lessons/`. Les commentaires `// Étape 1`,
   `// Étape 2`... correspondent aux étapes de la page.
4. Faites un exercice de la partie « À vous de jouer ».
5. Enregistrez.
6. Regardez l'écran : le résultat est-il celui que vous attendiez ?
7. Appuyez sur « Voir la solution » et comparez avec votre code.

### Mettre l'écran à jour

| | Touche | Effet |
|---|---|---|
| **Hot reload** | `r` | applique le code modifié et garde les valeurs à l'écran |
| **Hot restart** | `R` | applique le code modifié et repart de zéro |

Dans Android Studio, enregistrer suffit pour le hot reload. Dans un terminal, appuyez sur
`r` après avoir enregistré.

Faites un hot restart (`R`) quand :

- vous changez la valeur de départ d'une variable, comme `text` dans la leçon 1 ;
- vous ajoutez une variable à un `State`, comme `controller` dans le projet ;
- l'écran ne montre pas votre modification.

Après un hot restart, l'app revient à l'accueil : rouvrez la leçon.

### En cas d'erreur

- **Du code souligné en rouge :** l'app ne peut pas se mettre à jour. Lisez le premier
  message, les suivants en sont souvent la conséquence. Vérifiez les parenthèses, les
  virgules et les points-virgules.
- **Un écran d'erreur dans l'app :** lisez le premier message, à l'écran ou dans la console.
- **Vous êtes bloqué :** annulez avec **Ctrl+Z** jusqu'à ce que l'app remarche, puis
  recommencez par une petite modification.

## Les leçons

Faites-les dans l'ordre. Les fichiers sont dans `lib/lessons/`.

| # | Leçon | Ce que vous apprenez | Fichier |
|---|---|---|---|
| 1 | Structure d'un widget | la classe, le constructeur, la variable, `build()` | `structure_lesson.dart` |
| 2 | Structure d'une page | `Scaffold`, `AppBar`, `FloatingActionButton` | `page_lesson.dart` |
| 3 | Texte et icônes | `Text`, `Icon`, `TextStyle` | `text_lesson.dart` |
| 4 | Boîtes et espaces | `Container`, `Card`, `Padding`, `SizedBox` | `box_lesson.dart` |
| 5 | Lignes et colonnes | `Row`, `Column`, créer son propre widget | `layout_lesson.dart` |
| 6 | Boutons | `FilledButton`, `OutlinedButton`, `TextButton`, `IconButton` | `button_lesson.dart` |
| 7 | Stateless ou stateful | `StatelessWidget`, `StatefulWidget`, `setState()` | `state_lesson.dart` |
| 8 | Saisir du texte | `TextField`, `onChanged` | `input_lesson.dart` |
| 9 | Faire un choix | `SwitchListTile`, `CheckboxListTile`, `Slider` | `choice_lesson.dart` |
| 10 | Listes | `ListView.builder`, `ListTile` | `list_lesson.dart` |
| 11 | Changer de page | `Navigator.push`, `Navigator.pop` | `navigation_lesson.dart` |
| 12 | Messages | `SnackBar`, `AlertDialog` | `message_lesson.dart` |
| 13 | Animations | `AnimatedContainer`, `Duration` | `animation_lesson.dart` |
| 14 | Internet | `http`, JSON, `async` et `await` | `internet_lesson.dart` |
| 15 | Garder des données | `shared_preferences`, `initState()` | `storage_lesson.dart` |
| 16 | Projet : ma liste | tout réunir | `project_lesson.dart` |

À savoir :

- **Leçon 7 :** l'éditeur souligne `int count` dans la version stateless. C'est voulu : il
  rappelle que ce type de widget ne doit avoir que des champs `final`.
- **Leçon 14 :** il faut une connexion Internet.
- **Leçon 15 :** testez sur Windows ou sur un téléphone. Chrome lancé par Flutter peut
  oublier les données quand vous le fermez.

## Le projet

L'entrée 16 est une petite app à construire vous-même : une liste de courses. Partez de
`lib/lessons/project_lesson.dart`, qui contient seulement un titre et une liste de trois
articles, pas encore affichée. Écrivez votre code sous `// Votre code ici`.

Faites les 6 exercices de « À vous de jouer » dans l'ordre :

1. Affichez chaque article.
2. Au-dessus des articles, mettez un champ de saisie pour en ajouter.
3. Supprimez un article quand on appuie dessus.
4. Affichez « La liste est vide » quand il n'y a plus d'article.
5. Videz le champ après chaque ajout, puis faites un hot restart.
6. N'ajoutez rien si le champ est vide.

La solution complète est dans `solutions/shopping_list.dart`. Essayez d'abord sans la
regarder.

## Où est quoi ?

```
lib/
  main.dart          le point de départ
  home_page.dart     l'accueil : la liste des leçons
  lesson.dart        ce que contient une leçon, une étape, un exercice
  lesson_page.dart   la page qui affiche une leçon
  theme.dart         les couleurs et les styles
  lessons.dart       l'ordre des leçons
  lessons/           les widgets des leçons : vos fichiers de travail
  texts/             les explications, les étapes et les exercices
solutions/           la solution du projet
fonts/               les polices
pubspec.yaml         le nom, les dépendances, les polices
```

**Pour faire le TP, vous modifiez seulement les fichiers de `lib/lessons/`.**

Les dossiers `android/`, `ios/`, `web/`, `windows/`, `macos/` et `linux/` contiennent ce
qu'il faut pour chaque plateforme. Pour débuter, vous n'avez pas besoin d'y toucher.

## Mémo

### Les options courantes

| Option | Rôle | Exemples |
|---|---|---|
| `child` | un seul widget à l'intérieur | `Container`, `Card`, boutons |
| `children` | une liste de widgets | `Row`, `Column` |
| `title` | le texte principal | `AppBar`, `ListTile` |
| `color`, `style` | l'apparence | `Icon`, `Text` |
| `width`, `height`, `padding` | la taille et l'espace | `Container` |
| `mainAxisAlignment` | la place des enfants | `Row`, `Column` |
| `onPressed`, `onTap` | l'action quand on appuie | boutons, `ListTile` |

Chaque widget a ses propres options. Dans Android Studio, **Ctrl+Espace** affiche la liste.

### Stateless ou stateful ?

| | `StatelessWidget` | `StatefulWidget` |
|---|---|---|
| Ses données | ne changent pas (`final`) | peuvent changer |
| Classes à écrire | 1 | 2 : le widget et son `State` |
| Pour mettre l'écran à jour | le parent donne de nouvelles données | on appelle `setState()` |
| Exemples | un texte, une carte | un compteur, un formulaire |

**La règle :** commencez par un `StatelessWidget`. Passez à un `StatefulWidget` seulement
si le widget doit lui-même retenir une valeur qui change.

## Aller plus loin

### Debug, profile, release

| Mode | Pour | Commande |
|---|---|---|
| **debug** | développer, avec le hot reload | `flutter run` |
| **profile** | mesurer la vitesse, sur un vrai téléphone | `flutter run --profile` |
| **release** | distribuer l'app | `flutter run --release` |

- **JIT** (debug, sur mobile et ordinateur) : le code est compilé pendant que l'app tourne.
- **AOT** (profile et release) : le code est compilé avant, pour une app rapide.
- Sur le web, Dart est compilé en JavaScript.

### DevTools

DevTools ressemble aux outils de développement d'un navigateur : inspecter les widgets,
mettre en pause le code, voir la mémoire. Lancez l'app en debug, puis ouvrez le lien
« DevTools » affiché dans le terminal, ou le bouton d'Android Studio.

### Créer la version finale

| Plateforme | Commande | Résultat |
|---|---|---|
| Android | `flutter build apk` | `build/app/outputs/flutter-apk/app-release.apk` |
| Windows | `flutter build windows` | le dossier `build/windows/x64/runner/Release/` |
| Web | `flutter build web` | le dossier `build/web/`, à mettre sur un serveur |

- **Windows :** partagez tout le dossier, pas seulement le fichier `.exe`. Sur certains
  PC, il faut aussi installer Microsoft Visual C++ Redistributable.
- **Play Store :** il faut `flutter build appbundle` et votre propre clé de signature.
  Ici, l'APK est signé avec une clé de test : parfait pour essayer, pas pour publier.
- **iOS et macOS** se compilent sur un Mac, **Linux** sur Linux.

**Internet sur Android :** la version release a besoin d'une permission. Elle est déjà dans
`android/app/src/main/AndroidManifest.xml`. Pensez à l'ajouter dans vos propres projets :

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

### Si vous connaissez Android

| Android (vues XML) | Flutter |
|---|---|
| `TextView`, `Button` | `Text`, `FilledButton` |
| `EditText` | `TextField` |
| `LinearLayout` | `Row`, `Column` |
| `RecyclerView` et son Adapter | `ListView.builder` |
| `Intent` vers une autre page | `Navigator.push` |
| `textView.setText(...)` | `setState(...)` |
| `build.gradle` | `pubspec.yaml` |

Jetpack Compose est plus proche de Flutter : là aussi, l'interface est décrite en code.

### Ajouter votre leçon

1. Créez un fichier dans `lib/lessons/` avec votre widget.
2. Copiez un fichier de `lib/texts/` et donnez-lui un nouveau nom.
3. Dans cette copie, changez le nom de la variable (par exemple `myLesson`), l'import de la
   leçon, les textes, `file` et `demo`.
4. Dans `lib/lessons.dart`, importez votre fichier de textes et ajoutez `myLesson` à la
   liste.

Faites un hot restart : votre leçon apparaît sur l'accueil.

### Liens

- [Documentation Flutter](https://docs.flutter.dev/)
- [Catalogue des widgets](https://docs.flutter.dev/ui/widgets)
- [Le langage Dart](https://dart.dev/language)
- [DevTools](https://docs.flutter.dev/tools/devtools)
- [Publier sur Android](https://docs.flutter.dev/deployment/android)
