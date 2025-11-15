import 'package:flutter/material.dart';
import 'package:habit_tracker/screens/home_screen.dart';
import 'package:habit_tracker/screens/profil_screen.dart';
import 'package:habit_tracker/screens/progress_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<Widget> pages = [HomeScreen(), ProgressScreen(), ProfilScreen()];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        body: pages.elementAt(_selectedIndex),
        bottomNavigationBar: NavigationBar(
          backgroundColor: Colors.teal,
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
            NavigationDestination(
              icon: Icon(Icons.show_chart),
              label: 'Progress',
            ),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
          ],
          onDestinationSelected: (int value) {
            setState(() {
              _selectedIndex = value;
            });
          },
          selectedIndex: _selectedIndex,
        ),
      ),
    );
  }
}
