import 'package:flutter/material.dart';
import 'ui/character_list.dart';

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Color(0xFF7F0909),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Color(0xFFFFC500),),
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
