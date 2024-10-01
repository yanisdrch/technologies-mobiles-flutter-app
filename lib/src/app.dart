import 'package:flutter/material.dart';
import 'ui/character_list.dart';

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(
        body: CharacterList(),
      ),
    );
  }
}
