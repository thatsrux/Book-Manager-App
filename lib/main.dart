import 'package:flutter/material.dart';
import 'package:mobile/Screens/statistiche.dart';

import 'package:mobile/Screens/home.dart';
import 'package:mobile/Screens/categorie.dart';
import 'package:mobile/Screens/cerca.dart';

void main() => runApp(const NavigationBarApp());

class NavigationBarApp extends StatelessWidget {
  const NavigationBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Book Manager',
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFAC14)),
          useMaterial3: true),
      home: const NavigationExample(),
    );
  }
}

class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: Colors.amber,
        selectedIndex: currentPageIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.list),
            label: 'Categorie',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Cerca',
          ),
          NavigationDestination(
            icon: Icon(Icons.query_stats_rounded),
            label: 'Statistiche',
          ),
        ],
      ),
      body: <Widget>[
        /// Home page
        Home(theme),

        /// Categorie page
        Categorie(theme),

        /// Cerca page
        const Cerca(),
        // Statistiche page
        Statistiche(theme),
      ][currentPageIndex],
    );
  }
}
