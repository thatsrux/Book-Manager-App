import 'package:flutter/material.dart';
import 'package:mobile/Screens/impostazioniUtente.dart';
import 'package:mobile/Screens/statistiche.dart';

import 'package:mobile/Screens/home.dart';
import 'package:mobile/Screens/categorie.dart';
import 'package:mobile/Screens/cerca.dart';
import 'package:mobile/Services/notifications_service.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:timezone/data/latest.dart' as tz;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  NotificationService().initNotification();
  requestNotificationPermissions();
  tz.initializeTimeZones();
  runApp(const NavigationBarApp());
}

Future<void> requestNotificationPermissions() async {
   final PermissionStatus status = await Permission.notification.request();
   if (status.isGranted) {
      // Notification permissions granted
   } else if (status.isDenied) {
      // Notification permissions denied
   } else if (status.isPermanentlyDenied) {
      // Notification permissions permanently denied, open app settings
      //await openAppSettings();
   }
}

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
    return 
    Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: const Icon(Icons.book),
          title: Text(
              currentPageIndex == 0 ? 'Book Manager' :
              currentPageIndex == 1 ? 'Categorie' :
              currentPageIndex == 2 ? 'Cerca' :
              currentPageIndex == 3 ? 'Statistiche' : '',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ImpostazioniUtente()),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(right: 18),
                child: const Icon(Icons.account_circle),
              ),
            )
          ]),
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
        Home(),

        /// Categorie page
        Categorie(),

        /// Cerca page
        Cerca(),
        // Statistiche page
        Statistiche(),
      ][currentPageIndex],
    );
  }
}
