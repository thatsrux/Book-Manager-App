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
        title: const Text('My Library', style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        actions: const [Icon(Icons.account_circle)]
      ),
      body: ListView(
        children: [
          const Text('Bentornato Giasen! ',
          style: TextStyle(fontSize: 25,fontWeight: FontWeight.normal),),
          const Text('Cosa leggeremo oggi? ',
            style: TextStyle(fontSize: 25,fontWeight: FontWeight.normal),),
          const Text('Aggiunti di recente',
            style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
        GridView.count(
          shrinkWrap: true,
          primary: false,
          padding: const EdgeInsets.all(20),
          crossAxisSpacing: 25,
          mainAxisSpacing: 15,
          crossAxisCount: 2,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[100],
              child: const Text("He'd have you all unravel at the"),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[200],
              child: const Text('Heed not the rabble'),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[300],
              child: const Text('Sound of screams but the'),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[400],
              child: const Text('Who scream'),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[500],
              child: const Text('Revolution is coming...'),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[600],
              child: const Text('Revolution, they...'),
            ),
          ],
        )
      ]),

      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _count++),
        tooltip: 'Increment Counter',
        child: const Icon(Icons.add),
      ),
    );
  }
}
