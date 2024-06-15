import 'package:flutter/material.dart';

class Home extends StatelessWidget{
  final theme;
  const Home(this.theme, {super.key});

  @override
  Widget build(BuildContext context) {
    return const ScaffoldHome();
  }
}


class ScaffoldHome extends StatefulWidget {
  const ScaffoldHome({super.key});

  @override
  State<ScaffoldHome> createState() => _ScaffoldHomeState();
}

class _ScaffoldHomeState extends State<ScaffoldHome> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: const Icon(Icons.book),
        title: const Text('Sample Code'),
        actions: [Icon(Icons.account_circle)]
      ),
      body: [
         Text('Bentornato Giasen! '),
         Text('Bentornato Giasen! ');
      ],
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _count++),
        tooltip: 'Increment Counter',
        child: const Icon(Icons.add),
      ),
    );
  }
}
