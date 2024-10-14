import 'package:flutter/material.dart';
import 'ui/character_list.dart';

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Color.fromARGB(255, 31, 30, 30),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Color.fromARGB(245, 31, 30, 30),),
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Color(0xFFF5F5F5)), // Texte principal
          bodyMedium: TextStyle(color: Color(0xFFF5F5F5)), // Texte secondaire
          titleLarge: TextStyle(color: Color(0xFFF5F5F5)), // Titres
        ),
      ),
      home: Scaffold(
        body: CharacterList(),
      ),
    );
  }
}
