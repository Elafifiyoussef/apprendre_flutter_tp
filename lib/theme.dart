import 'package:flutter/material.dart';

// Les couleurs de l'app.
const night = Color(0xFF04203F);
const blue = Color(0xFF0468D7);
const paper = Color(0xFFF3F8FC);
const sun = Color(0xFFFFD23F);

// Un écran large : ordinateur ou projecteur.
bool isWide(BuildContext context) => MediaQuery.sizeOf(context).width > 800;

// Les grands titres.
TextStyle titleStyle(double size, {Color? color}) => TextStyle(
  fontFamily: 'RobotoCondensed',
  fontSize: size,
  fontWeight: FontWeight.bold,
  height: 1.08,
  color: color,
);

// Les extraits de code.
const codeStyle = TextStyle(
  fontFamily: 'RobotoMono',
  fontSize: 18,
  height: 1.5,
  color: Colors.white,
);

const _buttonText = TextStyle(
  fontFamily: 'Roboto',
  fontSize: 22,
  fontWeight: FontWeight.bold,
);
const _buttonPadding = EdgeInsets.symmetric(horizontal: 28, vertical: 18);

// Le style commun à toute l'app.
ThemeData get appTheme => ThemeData(
  fontFamily: 'Roboto',
  colorScheme: ColorScheme.fromSeed(
    seedColor: blue,
    primary: blue,
    onSurface: night,
  ),
  scaffoldBackgroundColor: paper,
  textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 18)),
  appBarTheme: AppBarTheme(
    backgroundColor: blue,
    foregroundColor: Colors.white,
    toolbarHeight: 88,
    titleTextStyle: titleStyle(32, color: Colors.white),
  ),
  listTileTheme: const ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 6),
    minLeadingWidth: 48,
    titleTextStyle: TextStyle(
      fontFamily: 'Roboto',
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: night,
    ),
    subtitleTextStyle: TextStyle(
      fontFamily: 'Roboto',
      fontSize: 18,
      color: night,
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: sun,
    foregroundColor: night,
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: sun,
      foregroundColor: night,
      padding: _buttonPadding,
      textStyle: _buttonText,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: blue, width: 2),
      padding: _buttonPadding,
      textStyle: _buttonText,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      padding: _buttonPadding,
      textStyle: _buttonText,
    ),
  ),
);
