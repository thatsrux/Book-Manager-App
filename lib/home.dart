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
        actions: [Container(
          margin: const EdgeInsets.only(right: 18),
          child: const Icon(Icons.account_circle),
        )]
      ),
      body: ListView(
        children: [
          Container(padding: const EdgeInsets.only(left:30,top:30),
              child: const Text("Bentornato Giasen!\n   Cosa leggeremo oggi?",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),)),
          Container(padding: const EdgeInsets.only(left:20,top:50),
              child: const Text("Aggiunti di recente",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),)),
        GridView.count(
          shrinkWrap: true,
          primary: false,
          padding: const EdgeInsets.only(left:20,right:20,top:10,bottom: 10),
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
        tooltip: 'Aggiungi un nuovo libro',
        child: const Icon(Icons.add),
      ),
    );
  }
}
