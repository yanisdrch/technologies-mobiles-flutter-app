import 'package:flutter/material.dart';
import 'ui/character_list.dart';
import 'ui/gryffindor_list.dart';

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Color.fromARGB(255, 31, 30, 30),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: Color.fromARGB(245, 31, 30, 30),
        ),
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Color(0xFFF5F5F5)),
          bodyMedium: TextStyle(color: Color(0xFFF5F5F5)),
          titleLarge: TextStyle(color: Color(0xFFF5F5F5)),
        ),
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 31, 30, 30),
        title: Text('Harry Potter Characters'),
      ),
      drawer: Drawer(
        child: Container(
          color: Color.fromARGB(255, 31, 30, 30),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(245, 31, 30, 30),
                ),
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: Color(0xFFF5F5F5),
                    fontSize: 24,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home, color: Color(0xFFF5F5F5)),
                title: Text(
                  'Home',
                  style: TextStyle(color: Color(0xFFF5F5F5)),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => MainScreen()),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.school, color: Color(0xFFF5F5F5)),
                title: Text(
                  'Gryffindor',
                  style: TextStyle(color: Color(0xFFF5F5F5)),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GryffindorList()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: CharacterList(),
    );
  }
}
